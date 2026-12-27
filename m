Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.74.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396805;
	b=aNIUlpWDzFEFUP5mnqlsIfnEL8J8lJ1/Qx2w1oszM6fP8098jHJjTUvImnxS8sOxc5Pg
	 bowVKNdfzL1fxGEZ/qA+ZojlSwGASZStR0TZjM5/EuwbordgRQLuXCAoFpoTwRjyq8CtF
	 nfH2wAiCiNqQyzThuU5D+5nIjWl+xSv7LkzzoKgJJe8BL/kliebW2iLFfHCTThHLmCFTm
	 XvvwAfzd+sqBQ9yiRsn6gWODYC0/kPiXOEOwvsOrJ8spsSdZ1fRGKJNpB3IqtdyxpQ3Oj
	 WT1ImG3VlNOjSLjdHi2s/iq9RT/w28eUPD3tfJNg6iZDByfPQ0k5mi1L5A3qNPaAqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396805;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Content-Type:Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-JNJ;
	bh=S0w1hHc24IbI1s5QBQg6FORzhuuJTwZO1tUOAMasK1c=;
	b=wopnQNx2U5N9n+6Po4sE9AJ1GSBTrBTtdG5MBztPPLmvxC+vM9Sz+FIwrVUa5/YzJCPi
	 5T7jpmettyuGL/0FCnAdh5uQC4j3d2YAS8jZcbsw3SBYgeFS2p+rg/jbu/K3b2TqvhVnV
	 zOonpgm0s8BRf6Ju+1pgThXFk2MuX1en/eGppJnegoF/VkcefkkeqIPD1EXQ7SZcBXE5I
	 EWh62VRJ2pKCX4OUN69cW9HCWbXAXjgtViEArWMgMUsBoI/zlQVdxcJaWhJF2SoMwp6GE
	 Zhwgu8GlbrhUgT/4BFfbIS5h5szve9qwTzPIg8G/Fvq8LvTp8YivosKNi3UFRvs+syQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=j42uI+tM;
	arc=none smtp.remote-ip=57.103.74.33
Received: from outbound.ms.icloud.com (ms-2002g-snip4-11.eps.apple.com [57.103.74.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C74606A31A
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 18:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=j42uI+tM
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-5 (Postfix) with ESMTPS id 4457218001DA;
	Sun, 27 Dec 2026 18:40:02 +0000 (UTC)
X-ICL-RepId: 01a2b8cd-746f-7344-ba09-003eb5076ad4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798396804; x=1829932804; bh=S0w1hHc24IbI1s5QBQg6FORzhuuJTwZO1tUOAMasK1c=; h=From:Content-Type:Mime-Version:Subject:Message-Id:Date:To:x-icloud-hme; b=j42uI+tMxK0IdAC6/16/fSMcJjjptxXCkSds99Jde4OR2nh00nR02TTfDp8IIOFgwFz12a5SjLNoZ3YmtCndOLF4qg8++44Tcq6fu4jMdSQ5egxxlG0v3BqwdHqKfl1+v/DDDP8GJhBe0OzDZ2fz34XYFbKHjB/3LASiujv1tRynAfAXTMJGp3S0lMZgHAUMllOqvERVUA1eFrmK6TGCVrzbTe8QCQAJC96kwLQbUaqyhyg/h8K3hTut5Qjwx9x/xH7dwfpefTTQkgvyGsFaxLG1z3i8VbpNg9jCuZAH1DfXpF3Q4eE6KVORL2vAEbEahxG+vgO2a5qv4thDKjCkjg==
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-5 (Postfix) with ESMTPSA id BC7F818000B9;
	Sun, 27 Dec 2026 18:40:00 +0000 (UTC)
From: dominik.a.frisch@icloud.com
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_B0F31D14-1D2A-4AD2-BD12-1470CCE5CC61"
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: io_uring: read of a signalfd ends with -EAGAIN after 127 unrelated
 signals
Message-Id: <DABBEF41-0309-4039-97B3-C1A935949ECB@icloud.com>
Date: Sun, 27 Dec 2026 19:39:48 +0100
Cc: io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: axboe@kernel.dk
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Authority-Info-Out: v=2.4 cv=f8Hdl+yM c=1 sm=1 tr=0 ts=6b315b82
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=fTT_BlTF5xfLCWSJyvcG:22 a=BDcwyMtJk_MHg7DUY1wA:9 a=CjuIK1q_8ugA:10
 a=4r8QAWmt0n7NiLljjPUA:9 a=JMNH9X61SiQA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NCBTYWx0ZWRfX01l8dTLhI6qV
 yPHcCdwLmB8hqtx80qZY5Hz8OzG8BrEVraMP1xyl7/2j9CTb++cBfjcVFCgxjeBJywmJGEO+DdU
 xVObMqq9n2BC8YaWfcLjNNRU6gS0OHmPSOgaaQyVgoL0Jq3doOk8WrWZ+L1oKkMMJ//QS+NN3jk
 PGxyxpEaB/YMZUgGbdGitGCJP4Li5fHPi6Js+7LY2O3q7g0oYL4sXJncETXduzUzBIt5e9S0Vhy
 LdsYzomtKacuwHcJd7XvE4I6xbG7W0uum09oihG0BGWiAuGubRhGm33Aak/FzJmZ5FeZyLrJMpt
 LpbUR7WCg4wfklEiHvUQIbWcYq+N/WrBF99S1Vbhp/Q8+y2f0NLo+CCmW5Z6yU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NCBTYWx0ZWRfX/2Z73pI5wcds
 bAYijen0MD5vI9l31Es99uJ/be63IfmMZUUqv1WE7jXvH41MHzbRtl2uE3aJytr+HqomQmiUbvd
 pxTryZmJ+5UW+HgFWaHHHVwLgVtZYyY=
X-Proofpoint-GUID: q4ZLduXfEm2ZFIXNjFQAbu_OsqA71DVI
X-Proofpoint-ORIG-GUID: q4ZLduXfEm2ZFIXNjFQAbu_OsqA71DVI
X-JNJ: AAAAAAABJvSwIy0vteQT8z9E2QW6o21gI+HhNhCpaMGkUYjGQLirVvg8jpHlQ7JGdpfjDd
 7WGpcjvKYpMHkrSccipq85e43N97u2dnvAHJWJIDxvhPR5ZfEhzn/DtfgipWAad4uJWy4q
 nIfjASsnYR5CTF+ete0GyiRAWc1vgL4wcIShufgdaBaKzHJjQiWeHiMPWKRdAL+ShPhKPd
 qub7I7ohwiQ3pdWA2Gt0e22Eda8Do73VaKw8QRHRnMwenzMIeiCKc7MJJsVKLFtMp96qhl
 cZaPawSPwII9uS0qYrg7EZchXNtDQG971HjpQTnqKm3b8ZxeXzfdSt25RCoXTyT4UdZj82
 qdozPvjuN9uQgsrTdCH/bQQwlAUBcbJ6ZmFIKU7X4ILpDcEO3nZDDcSnQ/gcGJq92hhxko
 O95M2bxDT4pvX95TPe6TGTxxGQV97e1arJO/1RQ4ogFd7thA1ZLN6CD+I5oajbPVHxkSnA
 qK37XUlBKxHeHlqQMhooom/pasrc++WI5uIUx+C0tJMcz7DuMkfOSiWQF3nh8KHpeSHRQo
 pq7UE6J7fSuVwO7xhXIrCGugBa/u2AsT+6wFIhVAI9M6tWlnDcjViQJdZdilKQc1kT4i9I
 uIlJx/wjLxOJ8UX5F1W7Au4pZLBmsq+U9IhkNwJUornMKld/l506TpS2O9TDlKFjduWHGM
 jOMMWVrTKpWG/sgIrk9PLDNJzivZfjqxLyC4dHqLY8EW2VE6YddRn4LNdJ8lmFl51mbRT1
 NVaTJ892dc3eKQFAlVz+gWYHBFYz+ubnH7jl8jf3p6pNj+bA/VxPJX/t217AWDnhk6Ruhr
 9qQB0icpRAaKaA3hWDBcjozCPal+KfbQSooMH8mEwT7tT+M7wVYe8Uctvr7jfBnrvKspSt
 dZbT9kucAUnjuGUGywBjFdPWT147wjFJYlr+rNoTmdl/dqzq28kDRFMJ6nFZ72JX1iYkto
 OwIe+tvC+upLZ1d11B9Qu5yHb/oMLPtJTCiWBCo0cjXf93leTF86qm8/UZlcYHDsOuJZKH
 QlusMvpc1QJMMkvukkkIVracdvq+id0p8xDP6B550G18Nqn5fxUMngi3NrT7Yqfty+PK2Y
 TM805qdLKwwF2MLYaau4/LNuqzqeYKvg2MUcj5DL3YeXOG4uD0xwNURW99wcE+hHV6LuEw
 e2RSZSui5o+voqOONHbWMl519gHaIGl3T+1pJQRwqaIXw=


--Apple-Mail=_B0F31D14-1D2A-4AD2-BD12-1470CCE5CC61
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

Hi,

An IORING_OP_READ of a nonblocking signalfd normally waits, through poll,
until a wanted signal arrives. It gives up with -EAGAIN if enough unwanted
signals arrive first. In the attached program, 127 blocked signals outside
the signalfd's mask end the read. With a blocking signalfd the same loop
passes 1000 signals and the read then returns the wanted one.

As far as I can tell from the source:

- signalfd_notify() wakes sighand->signalfd_wqh for every signal, without a
  key that says which one.
- io_uring checks the file, finds no event, and as the poll is one-shot,
  issues the read again. Each round uses up one of the APOLL_MAX_RETRY
  attempts in io_req_alloc_apoll().
- After the last one, io_arm_apoll() returns IO_APOLL_ABORTED, and for a
  nonblocking file the -EAGAIN becomes the result.

The comment on APOLL_MAX_RETRY says that the condition should rarely trigger
even once. Here an ordinary stream of other signals triggers it.

Is -EAGAIN meant to be a possible result, so that callers must submit the
read again? Or should a wakeup after which vfs_poll() reports no event not
count as an attempt? I have no patch, because I do not know which other
files rely on the limit.

I found this with Claude Code, an AI coding tool, which also wrote the
test program and drafted this mail.

Tested on a79543c10b20, x86-64.

--Apple-Mail=_B0F31D14-1D2A-4AD2-BD12-1470CCE5CC61
Content-Disposition: attachment;
	filename=signalfd-eagain.c
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="signalfd-eagain.c"
Content-Transfer-Encoding: 7bit

// An io_uring read of a signalfd while unrelated blocked signals arrive.
// Build: gcc -O2 -Wall signalfd-eagain.c -o signalfd-eagain
// Expected: the read waits for SIGUSR1. Observed: it ends with -EAGAIN.
#define _GNU_SOURCE
#include <errno.h>
#include <linux/io_uring.h>
#include <poll.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/signalfd.h>
#include <sys/syscall.h>
#include <unistd.h>

static void die(const char *what) { perror(what); exit(2); }

int main(void)
{
	sigset_t all, want;
	sigfillset(&all);
	sigprocmask(SIG_BLOCK, &all, 0);
	sigemptyset(&want);
	sigaddset(&want, SIGUSR1);
	int fd = signalfd(-1, &want, SFD_CLOEXEC | SFD_NONBLOCK);
	struct io_uring_params p = {0};
	int ring = syscall(SYS_io_uring_setup, 4, &p);
	if (fd < 0 || ring < 0) die("setup");
	size_t cql = p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe);
	char *q = mmap(0, cql + 4096, PROT_READ | PROT_WRITE, MAP_SHARED, ring, IORING_OFF_SQ_RING);
	struct io_uring_sqe *s = mmap(0, p.sq_entries * sizeof *s, PROT_READ | PROT_WRITE, MAP_SHARED, ring, IORING_OFF_SQES);
	if (q == MAP_FAILED || s == MAP_FAILED) die("mmap");
	struct signalfd_siginfo info;
	memset(s, 0, sizeof *s);
	s->opcode = IORING_OP_READ;
	s->fd = fd;
	s->addr = (unsigned long)&info;
	s->len = sizeof info;
	s->off = -1;
	*(unsigned *)(q + p.sq_off.array) = 0;
	__atomic_store_n((unsigned *)(q + p.sq_off.tail), 1, __ATOMIC_RELEASE);
	if (syscall(SYS_io_uring_enter, ring, 1, 0, 0, 0, 0) != 1) die("enter");
	unsigned *tail = (void *)(q + p.cq_off.tail);
	struct io_uring_cqe *c = (void *)(q + p.cq_off.cqes);
	int sent = 0;
	for (; sent < 1000 && !__atomic_load_n(tail, __ATOMIC_ACQUIRE); sent++) {
		sigqueue(getpid(), SIGRTMIN + 1, (union sigval){0});	/* not in the set */
		struct pollfd f = { ring, POLLIN, 0 };
		poll(&f, 1, 1);
	}
	if (__atomic_load_n(tail, __ATOMIC_ACQUIRE)) {
		printf("BUG: read ended with %d (%s) after %d unrelated signals\n", c->res, strerror(-c->res), sent);
		return 1;
	}
	kill(getpid(), SIGUSR1);
	struct pollfd f = { ring, POLLIN, 0 };
	poll(&f, 1, 1000);
	int done = __atomic_load_n(tail, __ATOMIC_ACQUIRE);
	printf("%s: %d unrelated signals, then the wanted one: %d\n", done && c->res == sizeof info ? "OK" : "BUG", sent, done ? c->res : 0);
	return 0;
}

--Apple-Mail=_B0F31D14-1D2A-4AD2-BD12-1470CCE5CC61--
