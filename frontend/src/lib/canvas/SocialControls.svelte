<script lang="ts">
	import Icon from '$lib/components/Icon.svelte';
	import { onDestroy } from 'svelte';
	import { m } from '$lib/paraglide/messages.js';
	import type { RoomState } from './room-client';
	import { toolbarMenu } from './toolbar-menu';
	let {
		room,
		ready,
		send
	}: {
		room: RoomState;
		ready: boolean;
		send: (op: string, payload: unknown) => boolean;
	} = $props();
	const own = $derived(room.members.find((member) => member.id === room.userId));
	let cooldown = $state(false);
	let cooldownTimer: ReturnType<typeof setTimeout> | undefined;
	onDestroy(() => clearTimeout(cooldownTimer));
</script>

<div class="flex items-center gap-1">
	<button
		type="button"
		class="btn btn-sm btn-ghost"
		data-testid="hand-toggle"
		aria-pressed={!!own?.handRaisedAt}
		disabled={!ready}
		onclick={() => send('room.hand', { raised: !own?.handRaisedAt })}
		><Icon name={own?.handRaisedAt ? 'handLowered' : 'handRaised'} /><span
			class="toolbar-label hidden sm:inline"
			>{own?.handRaisedAt ? m.social_lower_hand() : m.social_raise_hand()}</span
		><span class="sr-only sm:hidden"
			>{own?.handRaisedAt ? m.social_lower_hand() : m.social_raise_hand()}</span
		></button
	>
	{#if room.role !== 'spectator'}<details class="relative z-40" use:toolbarMenu>
			<summary
				class="toolbar-summary"
				aria-label={m.social_reactions()}
				title={m.social_reactions()}><Icon name="emoji" /></summary
			>
			<div
				class="toolbar-popover bg-base-100 flex w-64 flex-wrap justify-center gap-1 rounded-xl border p-3 shadow-xl"
			>
				{#each ['👍', '👎', '❤️', '👏', '🤔', '😂'] as emoji (emoji)}<button
						type="button"
						class="btn btn-sm btn-ghost reaction-choice"
						aria-label={m.social_react({ emoji })}
						disabled={!ready || cooldown}
						onclick={() => {
							if (send('room.react', { emoji })) {
								cooldown = true;
								cooldownTimer = setTimeout(() => {
									cooldown = false;
								}, 1100);
							}
						}}>{emoji}</button
					>{/each}
			</div>
		</details>{/if}
</div>
