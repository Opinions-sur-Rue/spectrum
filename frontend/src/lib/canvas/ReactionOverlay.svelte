<script lang="ts">
	import { onMount, untrack } from 'svelte';
	import { m } from '$lib/paraglide/messages.js';
	import type { ReactionEvent } from './room-client';
	let { roomId, reaction }: { roomId: string; reaction: ReactionEvent | null } = $props();
	const LIFETIME = 2600;
	// Small fixed offsets keep simultaneous reactions apart without drifting off-centre.
	const OFFSETS = [0, -9, 8, -4, 12, -13, 4];
	let entries = $state<(ReactionEvent & { id: number; expires: number; offset: number })[]>([]);
	let sequence = 0;
	let lastReaction: ReactionEvent | null = null;
	$effect(() => {
		const incoming = reaction;
		if (incoming === lastReaction) return;
		lastReaction = incoming;
		if (incoming?.roomId === roomId)
			untrack(() => {
				const id = ++sequence;
				entries = [
					...entries.slice(-4),
					{
						...incoming,
						id,
						expires: Date.now() + LIFETIME,
						offset: OFFSETS[(id - 1) % OFFSETS.length]
					}
				];
			});
	});
	onMount(() => {
		const timer = setInterval(() => {
			entries = entries.filter((entry) => entry.expires > Date.now());
		}, 500);
		return () => clearInterval(timer);
	});
</script>

<div
	class="reaction-overlay"
	role="status"
	aria-live="polite"
	aria-atomic="false"
	data-testid="room-reactions"
>
	{#each entries as entry (entry.id)}<div
			class="reaction-float"
			data-reaction-member={entry.memberId}
			style:left="calc(50% + {entry.offset}%)"
		>
			<span class="sr-only"
				>{m.social_reaction_from({ name: entry.nickname, emoji: entry.emoji })}</span
			>
			<div class="reaction-sway" aria-hidden="true">
				<span class="reaction-emoji">{entry.emoji}</span>
				<span class="reaction-caption">{entry.nickname}</span>
			</div>
		</div>{/each}
</div>

<style>
	.reaction-overlay {
		position: absolute;
		inset: 0;
		z-index: 6;
		pointer-events: none;
		overflow: hidden;
	}
	.reaction-float {
		position: absolute;
		top: 58%;
		width: 0;
		height: 0;
		animation: reaction-rise 2.6s cubic-bezier(0.2, 0.7, 0.3, 1) both;
	}
	.reaction-sway {
		display: flex;
		flex-direction: column;
		align-items: center;
		gap: 4px;
		width: max-content;
		transform: translate(-50%, -50%);
		animation: reaction-sway 2.6s ease-in-out both;
	}
	.reaction-emoji {
		font-size: clamp(40px, 6vw, 56px);
		line-height: 1;
		filter: drop-shadow(0 4px 8px #0002);
	}
	.reaction-caption {
		max-width: 160px;
		overflow: hidden;
		text-overflow: ellipsis;
		white-space: nowrap;
		border-radius: var(--v2-radius-pill);
		padding: 2px 10px;
		background: color-mix(in oklab, var(--color-base-100) 92%, transparent);
		color: var(--color-base-content);
		box-shadow: 0 2px 8px #0001;
		font-size: var(--v2-text-xs);
	}
	@keyframes reaction-rise {
		0% {
			opacity: 0;
			transform: translateY(24px) scale(0.6);
		}
		12% {
			opacity: 1;
			transform: translateY(0) scale(1.08);
		}
		22% {
			transform: translateY(-12px) scale(1);
		}
		75% {
			opacity: 1;
		}
		100% {
			opacity: 0;
			transform: translateY(-180px) scale(0.92);
		}
	}
	@keyframes reaction-sway {
		0%,
		100% {
			transform: translate(-50%, -50%);
		}
		35% {
			transform: translate(calc(-50% - 10px), -50%) rotate(-4deg);
		}
		70% {
			transform: translate(calc(-50% + 10px), -50%) rotate(4deg);
		}
	}
	@media (prefers-reduced-motion: reduce) {
		.reaction-float {
			animation: reaction-fade 2.6s linear both;
		}
		.reaction-sway {
			animation: none;
		}
	}
	@keyframes reaction-fade {
		0%,
		100% {
			opacity: 0;
		}
		10%,
		80% {
			opacity: 1;
		}
	}
</style>
