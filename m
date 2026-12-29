Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588428;
	b=sh0Cu53sLv5271umVXUEPZNR50PAFEp0R1GN22qaX5XGIcBkxc0ze2tlPG+BRosIOvB2
	 SSPcqUURmQMY+ByU6qPEWbwjTbzapBHL4Y6qiacOU70DUUxKOJnYwU36mfin7pXrvUk7x
	 kfiW3GSpEy/D3y5FFu70GdRoQ6MOTxMPGsCkeLf9nfD+lAKm9eq1JpxA2UFFVmyNYfn/8
	 QKGSEMm25Xa883nPboswCy1Hy46WkvcHFtls0f6yXB61zBu/JgojqLD9A6iTShau24YyI
	 rzZjXc+dvCxxVN7FxtSIO4jhfF30rrATcp60wuW+vdOUSQNX2/XUMw48Vqm3XztGiUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588428;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=PdtUa93kzFtXuV4ORHltE/f4Ni59anS/eLQcW9iF8Lk=;
	b=YhHFhXiGQXEDlPEGXTsvheZkSFSBiZOezOch0kSKCH7iubcfekvnI0Pf3ZN4ReuId2ZK
	 bZaamueapPegTJzWsN2+XRTEtDG/XR5zeMH++9R+EAEVk51BIs+BwtuT8pk5+5ykUGMhq
	 nW846GZfHeUg3tWDmvE5LdcfF38+YwahXIVQewqeRrmYklTLQvIdM1pktxFMnbXMmUXkP
	 B+pHkK+b/gaCglrlESERN+Ttpyh69q9vMTbBTgD9RCxzyZbnyCG/gDjAIljm92Uz6U8ij
	 UPzp8hpWvgVHeMfpAhsrxULzLzvbTjzKCKSRlZP6OGUA2sfihDG4zMDnZNYeEHYDTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE285606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 23:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE285606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8687237fdbdso970952a34.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 15:53:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588427; x=1799193227;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PdtUa93kzFtXuV4ORHltE/f4Ni59anS/eLQcW9iF8Lk=;
        b=w2V3Pc6TffjIb4CSacnivaHoaTRs+rg4RfqQfm2XE1aZlnBqUZWcxzT8G93qmJATiI
         49ggfXN2Si/d26Sri3wU/vyQZajOjArny78KvqpWJZ6uzVPDZjhUOYL66/ogXmnDEP1i
         HiIXYI3p/Jzraxd124PlvhfOxzNsJF+VctldH1yxG9cHcxEkzF9/JEns5zpG74x3iHjN
         FcwcAovuwmbjwE4neZhL0JELjplKmjiLqq+3rSAyO6szdL9GsBcpSyXY4GfGUYmkSfmv
         V9qwmyj9hAfoUR0VH2sV3gx6siV0pmrAmC1P4o1X3zyltpRIJTA3nb2e9WnulH3pTe0L
         Tr0w==
X-Forwarded-Encrypted: i=1; AL+hErHPUB3wVMgrMZXoWld+BcKGQ240Xz76TW9jf6iiqiOar1M7bytUXcPuP1d+XSQAA467nLR1In9L2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF20ah6ln2mtHthked3lRDAxdLpeUk4rXyDRLqL/NdU9eoyDICu
	QhqqDqYiuMivplx+kY+sTorlt7u3snSkj2Es0fTJg4NKtrfphaJ2no+67yQe/XyhdiRGoYal40q
	q1A88tFq1Hq+KNdF+IYI5idoAlH5Y4x4WpvdZJpOIAAqCDe2mpfegjQnmczs=
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c48:b0:4f4:f5b9:8c74 with SMTP id
 5614622812f47-589971a7fb6mr19094683b6e.0.1798588426816; Tue, 29 Dec 2026
 15:53:46 -0800 (PST)
Date: Tue, 29 Dec 2026 15:53:46 -0800
In-Reply-To: <20ebd96a-e82f-4643-a3fe-79bf3a64df1f@kernel.dk>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34480a.cb0b2b3a.6cf20.0081.GAE@google.com>
Subject: [syzbot ci] Re: io_uring/net: pass on the wakeup when a polled accept fails
From: syzbot ci <syzbot+ci88b9ba5a4ca115e6@syzkaller.appspotmail.com>
To: axboe@kernel.dk, io-uring@vger.kernel.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] io_uring/net: pass on the wakeup when a polled accept fails
https://lore.kernel.org/all/20ebd96a-e82f-4643-a3fe-79bf3a64df1f@kernel.dk
* [PATCH] io_uring/net: pass on the wakeup when a polled accept fails

and found the following issue:
general protection fault in sock_from_file

Full report is available here:
https://ci.syzbot.org/series/0ed69de2-363f-4c2d-8f22-7a56c57aa8f9

***

general protection fault in sock_from_file

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      3ef2b935f9cb583f7d01718962dcb6e136f76335
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/061caca4-4fec-491f-af27-3032b12cae5c/config

Oops: general protection fault, probably for non-canonical address 0xdffffc000000000b: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
CPU: 0 UID: 0 PID: 10156 Comm: syz.2.1102 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:sock_from_file+0x26/0x70
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000110c39085b CR3: 000000010edb6000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 io_accept_fail+0xf2/0x210
 io_req_defer_failed+0x1fd/0x410
 tctx_task_work_run+0x853/0xd10
 tctx_task_work+0x3f/0x60
 task_work_run+0x1d9/0x260
 __io_run_task_work+0x368/0x4d0
 io_uring_try_cancel_requests+0x584/0x640
 io_uring_cancel_generic+0x769/0xd20
 do_exit+0x390/0x2430
 do_group_exit+0x22d/0x2f0
 get_signal+0x1214/0x12d0
 arch_do_signal_or_restart+0xbb/0x860
 exit_to_user_mode_loop+0x10e/0x770
 do_syscall_64+0x336/0x540
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f33ff5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f340047d0e8 EFLAGS: 00000246 ORIG_RAX: 00000000000000ca
RAX: 0000000000000001 RBX: 00007f33ff835fa8 RCX: 00007f33ff5a9c99
RDX: 00000000000f4240 RSI: 0000000000000081 RDI: 00007f33ff835fac
RBP: 00007f33ff835fa0 R08: 3fffffffffffffff R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f33ff836038 R14: 00007ffe795a7e20 R15: 00007ffe795a7f08
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:sock_from_file+0x26/0x70
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 25 04 e1 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 be 1a 6c f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc9000ffdf520 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc9000ffdf5c8 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff11020dbe580
R13: 1ffff92001ffbea8 R14: ffff888106df2c00 R15: dffffc0000000000
FS:  00007f340047d6c0(0000) GS:ffff88818bb36000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f26a23fe2f8 CR3: 000000010edb6000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
