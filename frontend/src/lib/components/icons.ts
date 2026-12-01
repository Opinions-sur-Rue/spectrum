// Official Iconoir SVGs plus two local hands, bundled locally. No CDN or runtime icon requests.
import save from 'iconoir/icons/regular/floppy-disk.svg';
import cancel from 'iconoir/icons/regular/xmark.svg';
import eye from 'iconoir/icons/regular/eye.svg';
import eyeClosed from 'iconoir/icons/regular/eye-closed.svg';
import more from 'iconoir/icons/regular/more-horiz.svg';
import heading from 'iconoir/icons/regular/text-size.svg';
import bold from 'iconoir/icons/regular/bold.svg';
import italic from 'iconoir/icons/regular/italic.svg';
import list from 'iconoir/icons/regular/list.svg';
import trash from 'iconoir/icons/regular/trash.svg';
import check from 'iconoir/icons/regular/check.svg';
import link from 'iconoir/icons/regular/link.svg';
import unlink from 'iconoir/icons/regular/link-slash.svg';
import pin from 'iconoir/icons/regular/pin.svg';
import unpin from 'iconoir/icons/regular/pin-slash.svg';
import plus from 'iconoir/icons/regular/plus.svg';
import minus from 'iconoir/icons/regular/minus.svg';
import frame from 'iconoir/icons/regular/frame.svg';
import settings from 'iconoir/icons/regular/settings.svg';
import people from 'iconoir/icons/regular/group.svg';
import promote from 'iconoir/icons/regular/arrow-up-circle.svg';
import demote from 'iconoir/icons/regular/arrow-down-circle.svg';
import review from 'iconoir/icons/regular/task-list.svg';
import reset from 'iconoir/icons/regular/restart.svg';
import chat from 'iconoir/icons/regular/chat-bubble.svg';
import send from 'iconoir/icons/regular/send.svg';
import resize from 'iconoir/icons/regular/expand-lines.svg';
import headphones from 'iconoir/icons/regular/headset.svg';
import mic from 'iconoir/icons/regular/microphone.svg';
import micOff from 'iconoir/icons/regular/microphone-mute.svg';
import speaker from 'iconoir/icons/regular/sound-high.svg';
import history from 'iconoir/icons/regular/clock-rotate-right.svg';
import download from 'iconoir/icons/regular/cloud-download.svg';
import offline from 'iconoir/icons/regular/wifi-off.svg';
import help from 'iconoir/icons/regular/help-circle.svg';
import lock from 'iconoir/icons/regular/lock.svg';
import journal from 'iconoir/icons/regular/journal-page.svg';
import crown from 'iconoir/icons/regular/crown.svg';
import timer from 'iconoir/icons/regular/timer.svg';
import palette from 'iconoir/icons/regular/palette.svg';
import live from 'iconoir/icons/regular/antenna-signal.svg';
import noteAdd from 'iconoir/icons/regular/page-plus.svg';
// Iconoir has no open palm; these follow its 24px grid and 1.5 stroke.
import handRaised from '$lib/assets/icons/hand-raised.svg';
import handLowered from '$lib/assets/icons/hand-lowered.svg';
import emoji from 'iconoir/icons/regular/emoji.svg';

export const icons = {
	save,
	cancel,
	eye,
	eyeClosed,
	more,
	heading,
	bold,
	italic,
	list,
	trash,
	check,
	link,
	unlink,
	pin,
	unpin,
	plus,
	minus,
	frame,
	settings,
	people,
	promote,
	demote,
	review,
	reset,
	chat,
	send,
	resize,
	headphones,
	mic,
	micOff,
	speaker,
	history,
	download,
	offline,
	help,
	lock,
	journal,
	crown,
	timer,
	palette,
	handRaised,
	handLowered,
	live,
	noteAdd,
	emoji
};
export type IconName = keyof typeof icons;
