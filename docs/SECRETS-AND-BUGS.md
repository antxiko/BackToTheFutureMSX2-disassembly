# Secrets and bugs

## The shortcut

When Lorraine asks you to take her to the dance, **say no**. The game skips the rehearsal, the car, Biff, the guitar and the kiss: **eight scenes**. It only costs you one bad point, so you reach the [good ending](THE-ENDINGS.html) **without your parents ever having kissed**.

## The phone box trap

From the phone box you can call Doc and go straight to his house. It looks like a shortcut and it is the opposite: you miss George's accident, he does not count as saved, and there is no good ending any more.

## The missed call can be recovered

If you let the phone ring at night, you lose the camera and the game. But the fact that it has already rung **is not saved**: save, switch off, load again, and it rings once more.

## The silent poster

At the school, "go" does nothing until you look at the poster. **The game gives you no hint.**

## The letter

Give Doc the letter in his hand and he tears it up, and it is no use. Put it in his pocket and **he tears it up too, but it counts**: in 1985 he brings it out all patched together.

## The lock

Before showing the title, the program looks at a sector of the disk in an empty corner of the directory (`candado`, 0xDC20). If it does not find three numbers there, F5, F6 and F7, **it hangs without a word**. Whoever copied the files one by one left them behind.

## The bugs

- **Loading works by accident.** The line that shared out what was read has been turned into a comment. The start always goes to the first program, which passes it to the second, and that one to the third.
- **With no disk it does not warn you.** The program expects error 69, and the MSX gives 70. It only beeps. The message "there is no disk in the drive" **never gets to appear**.
- **Endless beeping** if the saved game's file is damaged.
- **Loading on scene 21** leaves the title's picture up.
- A few typos in Japanese. And in the program's comments, the title is written **"Buck to the future"**.

## The leftovers

- A routine for reading pictures in another format, which nothing uses.
- A line that only says "-12360": what would be left of a mistyped order to delete.
- **The pictures are dated 1996**, and the programs, 1986. *A guess of ours:* the computer's clock was ten years ahead.

## The dump going around has a wound

![as it comes out](imagenes/pic_34_danado.png)

![as it is](imagenes/pic_34.png)

*Top, picture 34 on the disks going around; bottom, as it is.*

One sector of the second disk was read wrongly, and that picture comes out split. **We have mended ours** with the sector from another dump. It is the only one damaged. To mend yours there is [a command](UNDER-THE-HOOD.html).

And the first disk has somebody's game inside, **saved on 11 October 1993**.

## The other dumps

- One **on a single disk** is incomplete: it filled up while being copied, and the pictures from 37 on are missing.
- One **on cartridge** is that same one, just as incomplete, put into a ROM with a tool from 2007.
