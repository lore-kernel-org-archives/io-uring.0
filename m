Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068815;
	b=h+fDzOH6Et5hH09Z+g2ETfWS8XP90hmgjlc4OF5d06iK/4pEy98RG1GbjSIkGO0Oa+cq
	 bRjaZbrLs4HOV2GB1BFKK/byX4nztL+/U2MZUxw7TAnWHaJPEUHWNYSbazY9TbwWmSK5q
	 Vo9jNBUczCmtG+0DktH5BFttPaAgCGR1DjP3ePDLqEb4GSSbVZarwTXrOlTxUuoPGgL8k
	 ThQTequ+eOE2lnbglN+UNqjrBIypdHVaTe9sAq2740vAVrNV5ET6b+pOs9h6IgkOXn5sh
	 5/yGvKtq8lfPqDqXqKLvn609rZ/KIO4Sn9yYFY4lqaeqfl2AtTN5m/l7SEuDDgGT9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068815;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=91W16ujJfCLp624sYEEe11V0XtgOuQyB2vwGcaBaC6g=;
	b=wup7MEJqqsi3quW+7UKW3vjISwP7GsKG7y+jXPt8tddHRtUGyE1gL6vmNJt3I8IS2qnC
	 gQamXzoqPR4Be7SOWV1fSiXQZsvevd2IndYuL1rpfw3QcH3in+zvFYy8khw+pjkh9Ot0j
	 Yfw96w3A+nhiaNxEOpb/5aKUZPnPXNPjY/YgMJFsbDmmocZqiwtl74lYGhbs3CQT4qTBl
	 qfjStSuTDD0M26DdSUXjvnLL9wVFEGgBi8OyZeXs7XT9EYG1BLpOUGqFbNuqePfn/eUWr
	 CsEGRGJHB9tG0CLdugJTZwJvG+YUe+BGkF1/Ls/JUjbFVsFtXePYSbQbnW8V2tUmzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76669606A31F
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 23:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76669606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8668acf2465so213322a34.1
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 15:33:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068814; x=1798673614;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91W16ujJfCLp624sYEEe11V0XtgOuQyB2vwGcaBaC6g=;
        b=YCqzDjIFHtg150xnT140h2ALTBCoa0xLM+D8YPsnMHmZ3tjG8crKvV5M1YiwnTgLjY
         7llzF/550v5gPk4FqYHIKpb3WUQykQ7AN5GfBw23Khbi7Bl7mQSUYkUsTC6St6MovWr7
         VRdPZljMM311/C2+TzydRcSFr4ETbdSEQzX8M1gYRpzlcb5ylE5E/1zd/CMBIN5i76qp
         fAjlDOdAmK347Sazdn3x1If5f2BcT2Lhl0zgHR9m6vnPfUWCfU4R3fCdUxpQ82P77qUT
         EMjYmDyO/hXVE7zJ2EKnjLMT3h3/giHhbPpBy9vy+aGo2FMmFFSnw5NxF+bIUVADqtqo
         bibw==
X-Forwarded-Encrypted: i=1; AL+hErFxcu/fvr0Pq/dYwOJXpN+63plncp/JhLY1cz0VwYW2A+lNTLLzt2HPc1WoEjEngts4DxZaJXgqFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4KvG1YjHwzn72boIZWSJyXcYUEi5sMpxb2NVyp3KTFQtD8Q5w
	nsDAplIF/H8yOO/wwnpYPeIXzTPhQqrwvwTVVeFeLK6npXKfbdzhYfYzie6FtaRdq34dAxAmmAU
	EAxbexImkqV8LVCkBi3nThPlC0Ut3UIfuamLlpaePtQRtQmUIVdNIJWyl/yk=
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1902:b0:582:11e6:f72a with SMTP id
 5614622812f47-5899d9c1598mr6026181b6e.33.1798068814431; Wed, 23 Dec 2026
 15:33:34 -0800 (PST)
Date: Wed, 23 Dec 2026 15:33:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c5a4e.730ae3bf.1c51ce.0036.GAE@google.com>
Subject: [syzbot] [io-uring?] WARNING in io_sq_thread_stop (2)
From: syzbot <syzbot+d8744aae9bc6488aa7a9@syzkaller.appspotmail.com>
To: axboe@kernel.dk, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    5789f030ad97 riscv: hwprobe: Document that keys describe t..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git for-next
console output: https://syzkaller.appspot.com/x/log.txt?x=156e99e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3d8ad646ea6fb76a
dashboard link: https://syzkaller.appspot.com/bug?extid=d8744aae9bc6488aa7a9
compiler:       riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: riscv64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/a741b348759c/non_bootable_disk-5789f030.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/58d503ca4d07/vmlinux-5789f030.xz
kernel image: https://storage.googleapis.com/syzbot-assets/10d5537be659/Image-5789f030.xz

The issue was bisected by AI to:

commit 22d9db9fd64a493525d692b32c556875b7254665
Author: Jens Axboe <axboe@kernel.dk>
Date:   Fri Oct 30 13:27:28 2026 +0000

    io_uring/sqpoll: don't attach to a thread that is canceling

reasoning:      https://syzkaller.appspot.com/ai_job?id=e696e38c-a02b-451c-bad4-5a1fc7e1cf87

AI-generated root cause summary:
io_sq_thread_stop() emits WARN_ON_ONCE(test_bit(IO_SQ_THREAD_SHOULD_STOP,
&sqd->state)) at io_uring/sqpoll.c:88 based on the stale assumption that it is
the only place setting IO_SQ_THREAD_SHOULD_STOP. However, when an SQPOLL thread
(io_sq_thread()) exits early due to a fatal signal (get_signal() returning true
in io_sqd_handle_event()), it unconditionally sets IO_SQ_THREAD_SHOULD_STOP on
sqd->state at io_uring/sqpoll.c:441 before calling io_uring_cancel_generic() so
concurrent io_sq_offload_create() attach attempts reject the dying thread. When
the last ring reference to sqd is later released via io_ring_exit_work() ->
io_ring_ctx_free() -> io_sq_thread_finish() -> io_put_sq_data() ->
io_sq_thread_stop(), the bit is already set and triggers the warning. The
condition is otherwise benign and cleanup proceeds safely.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d8744aae9bc6488aa7a9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+d8744aae9bc6488aa7a9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 22d9db9fd64a ("io_uring/sqpoll: don't attach to a thread that is canceling")

------------[ cut here ]------------
WARNING: [test_bit(IO_SQ_THREAD_SHOULD_STOP, &sqd->state)] io_uring/sqpoll.c:88 at io_sq_thread_stop+0x17a/0x1cc io_uring/sqpoll.c:88, CPU#0: kworker/u8:5/4973
Modules linked in:
CPU: 0 UID: 0 PID: 4973 Comm: kworker/u8:5 Not tainted syzkaller #0 PREEMPT 
Hardware name: riscv-virtio,qemu (DT)
Workqueue: iou_exit io_ring_exit_work
epc : io_sq_thread_stop+0x17a/0x1cc io_uring/sqpoll.c:88
 ra : io_sq_thread_stop+0x17a/0x1cc io_uring/sqpoll.c:88
epc : ffffffff81954d60 ra : ffffffff81954d60 sp : ffff8f8003487780
 gp : ffffffff8b14b300 tp : ffffaf801c1c5040 t0 : 1ffffffff2471f5c
 t1 : fffff5ef04662381 t2 : ffffffff9238fae0 s0 : ffff8f80034877c0
 s1 : ffffaf8023311c00 a0 : 0000000000000001 a1 : 0000000000000000
 a2 : 0000000000000002 a3 : ffffffff81954d60 a4 : 0000000000000000
 a5 : ffffaf801c1c6040 a6 : 0000000000000003 a7 : ffffaf8023311c0b
 s2 : 0000000000000001 s3 : ffffaf8023311d18 s4 : ffffaf801c0ee480
 s5 : ffffaf80233117c0 s6 : ffffaf801c0ee4e0 s7 : 0000000000000000
 s8 : ffffaf8023311c98 s9 : 1ffff5f00381dc00 s10: 0000000000000000
 s11: 1ffff5f00381dccf t3 : ffffffff882fda08 t4 : fffff5ef04662381
 t5 : fffff5ef04662382 t6 : 0000000000000002 ssp : 0000000000000000
status: 0000000200000120 badaddr: ffffffff81954d60 cause: 0000000000000003
[<ffffffff81954d60>] io_sq_thread_stop+0x17a/0x1cc io_uring/sqpoll.c:88
[<ffffffff81954e7a>] io_put_sq_data io_uring/sqpoll.c:105 [inline]
[<ffffffff81954e7a>] io_put_sq_data+0xc8/0x11e io_uring/sqpoll.c:100
[<ffffffff819550c8>] io_sq_thread_finish+0x1f8/0x2a0 io_uring/sqpoll.c:130
[<ffffffff80017252>] io_ring_ctx_free io_uring/io_uring.c:2322 [inline]
[<ffffffff80017252>] io_ring_exit_work+0x3f2/0x9cc io_uring/io_uring.c:2658
[<ffffffff801d9be2>] process_one_work+0x9c8/0x2328 kernel/workqueue.c:3495
[<ffffffff801ddffc>] process_scheduled_works kernel/workqueue.c:3578 [inline]
[<ffffffff801ddffc>] worker_thread+0x532/0xcaa kernel/workqueue.c:3659
[<ffffffff801ff2dc>] kthread+0x310/0x436 kernel/kthread.c:436
[<ffffffff8006c99e>] ret_from_fork_kernel+0x94/0xec6 arch/riscv/kernel/process.c:230
[<ffffffff867605e6>] ret_from_fork_kernel_asm+0x16/0x18 arch/riscv/kernel/entry.S:368


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
