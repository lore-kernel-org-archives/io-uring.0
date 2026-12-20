Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.62.254.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774801;
	b=k9vTHgUFzDIVqxMwlpAwktgK2huCkpa842DrCkMucnxdjgYfxdfq1BaNQDMJ1onkaqc4
	 WfloAG8vSCPcPdoUz77xypFTDp788ws6ni5o0P0Mdte8vTOvBNSGfawBU+XKMck4dDbhz
	 0QF3678CI4r+cn9aVJKVnHpus7SB6fwGe+hDgrW8SwtPW8Esll/PTcQLHNxvpX1zSOkDy
	 uID2FVGMKCw7co5BbAug2OQZ0qnBhthCzHdvs6QAH33nEO6KY59qmFMf9oT4ZqEY9Ku7h
	 QY8CdmdEotXwZXQBIrcqr1c0BJOKUNnPnU9ZMgoTtK7BU79vzmth0oI/QWjBnUXsCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r7NvDWizp6HARvO+UbIzb/E41MvIRyz8GbI4TCISmJ4=;
	b=mlRRprOMy9hb0OuAcR1wuCbvC4I3mN+s3Bx77RHHCjCiVJczHxiZzN+RrHSFiEttls77
	 8Oxb4xTuWCkPd33Wb/hu4wZMqkl3891a4CmcKLNGk3XYw1KJqvkUHI3GrQbDKNT16/tgt
	 uJJa80rjmNUiESqHntrbZHrNknEFXwGn7NISeUkAeAEj2ouUz/rmstU7AJBDGEdpQOeEg
	 5CdIJZvTNV70tylel2y4Gkdihg9Fs93QcJ4eD3Wvk82Jj6iBbGKpLr4VvZLpDs0UncVSC
	 9g74VLg3y9PYm/WwUQRyN4DxUis+EwO6I9Wkgu//3n6Nkar2klgmkwz6en5Lr5C+1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilvokhin.com;
	spf=pass smtp.mailfrom=ilvokhin.com;
	dkim=pass header.d=ilvokhin.com header.i=@ilvokhin.com header.a=rsa-sha256 header.s=mail header.b=gKADEt66;
	arc=none smtp.remote-ip=178.62.254.231
Received: from mail.ilvokhin.com (mail.ilvokhin.com [178.62.254.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE48606A31A;
	Sun, 20 Dec 2026 13:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ilvokhin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilvokhin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ilvokhin.com header.i=@ilvokhin.com header.a=rsa-sha256 header.s=mail header.b=gKADEt66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilvokhin.com;
	s=mail; t=1797774793;
	bh=r7NvDWizp6HARvO+UbIzb/E41MvIRyz8GbI4TCISmJ4=;
	h=From:To:Cc:Subject:Date;
	b=gKADEt66S0Z5nx3GTxz//clgqyprlxeMSPVrEJewsWsyjlCggdc6BNQ5U6Qnk2ElW
	 H5QlPPBMFfvLruKJY9grBn9md/aApy4aBxdqJdAQUy5kMS0wP612J3WLY74tBrBURm
	 idQmEJzNbnB5L/LNVR1BdsxqDYv6CZX7qJYj5DDc=
Received: from localhost.localdomain (shell.ilvokhin.com [138.68.190.75])
	(Authenticated sender: d@ilvokhin.com)
	by mail.ilvokhin.com (Postfix) with ESMTPSA id DE51511443E;
	Sun, 20 Dec 2026 13:53:12 +0000 (UTC)
From: Dmitry Ilvokhin <d@ilvokhin.com>
To: Jens Axboe <axboe@kernel.dk>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	=?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: [PATCH] futex: Make futex_q_init visible to compiler
Date: Sun, 20 Dec 2026 13:52:31 +0000
Message-ID: <20261220135231.83200-1-d@ilvokhin.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Constant futex_q_init defined in kernel/futex/requeue.c translation
unit. Because of that compiler is not aware futex_q_init has only few
non-zero fields and generates suboptimal code for struct futex_q
initialisation in other translation units.

For example, GCC 16.2.1 generates memcpy()-like loop for struct futex_q
init in __futex_wait() for x86_64:

    501: mov %edx,%eax
    503: add $0x20,%edx
    506: mov -0x7d9e9460(%rax),%r9
    50d: mov -0x7d9e9458(%rax),%rdi
    514: mov -0x7d9e9450(%rax),%rsi
    51b: mov -0x7d9e9448(%rax),%rcx
    522: mov %r9,(%rsp,%rax,1)
    526: mov %rdi,0x8(%rsp,%rax,1)
    52b: mov %rsi,0x10(%rsp,%rax,1)
    530: mov %rcx,0x18(%rsp,%rax,1)
    535: cmp $0x80,%edx
    53b: jb  501

Convert futex_q_init to FUTEX_Q_INIT macro and define it in
kernel/futex/futex.h header to make it visible in all translation units
to improve code generation.

Explicit zero initialisation of requeue_state field was dropped to avoid
moving of Q_REQUEUE_PI_NONE.

With patch applied, GCC 16.2.1 on x86_64 produces a better code:

    501: mov  %eax,%edx
    503: add  $0x20,%eax
    506: movq $0x0,(%rsp,%rdx,1)
    50e: movq $0x0,0x8(%rsp,%rdx,1)
    517: movq $0x0,0x10(%rsp,%rdx,1)
    520: movq $0x0,0x18(%rsp,%rdx,1)
    529: cmp  $0x80,%eax
    52e: jb   5501

This gives -1.9% instructions:k on KVM measured by:

    perf stat -e instructions:k -r 10 \
        perf bench futex hash -t 1 -r 1

 Metric          Baseline              Patched               Delta
+------------------------------------------------------------------+
 instructions:k  3453597397 (+-0.03%)  3387471385 (+-0.03%)  -1.95%

That is beind said, I think the main benefit is to avoid cache miss on
futex_q_init read access in __futex_wait() and it quite hard to capture
with microbenchmarks, since it constantly hammers this memory location.

Clang (23.1.5) a bit more stubborn and refused to produce better code
until recently [1], but next release should improve code generation as
well.

Since there is no need to have futex_q_init global anymore,
bloat-o-meter reports -162 bytes image size decrease on x86_64,
defconfig.

Link: https://github.com/llvm/llvm-project/pull/240876 [1]
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
---
 io_uring/futex.c        |  2 +-
 kernel/futex/futex.h    |  7 ++++++-
 kernel/futex/pi.c       |  2 +-
 kernel/futex/requeue.c  | 10 +---------
 kernel/futex/syscalls.c |  2 +-
 kernel/futex/waitwake.c |  2 +-
 6 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 615eaa9104b1..cf6f99e63037 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -337,7 +337,7 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
 
 	req->flags |= REQ_F_ASYNC_DATA;
 	req->async_data = ifd;
-	ifd->q = futex_q_init;
+	ifd->q = FUTEX_Q_INIT;
 	ifd->q.bitset = iof->futex_mask;
 	ifd->q.wake = io_futex_wake_fn;
 	ifd->req = req;
diff --git a/kernel/futex/futex.h b/kernel/futex/futex.h
index f00f0863ed44..d4c80673758b 100644
--- a/kernel/futex/futex.h
+++ b/kernel/futex/futex.h
@@ -224,7 +224,12 @@ struct futex_q {
 #endif
 } __randomize_layout;
 
-extern const struct futex_q futex_q_init;
+#define FUTEX_Q_INIT (struct futex_q) {				\
+	/* list gets initialized in futex_queue() */		\
+	.wake		= futex_wake_mark,			\
+	.key		= FUTEX_KEY_INIT,			\
+	.bitset		= FUTEX_BITSET_MATCH_ANY,		\
+}
 
 enum futex_access {
 	FUTEX_READ,
diff --git a/kernel/futex/pi.c b/kernel/futex/pi.c
index 98f1b962e59a..e715e356897f 100644
--- a/kernel/futex/pi.c
+++ b/kernel/futex/pi.c
@@ -990,7 +990,7 @@ int futex_lock_pi(u32 __user *uaddr, unsigned int flags, ktime_t *time, int tryl
 	struct hrtimer_sleeper timeout, *to;
 	struct task_struct *exiting;
 	struct rt_mutex_waiter rt_waiter;
-	struct futex_q q = futex_q_init;
+	struct futex_q q = FUTEX_Q_INIT;
 	DEFINE_WAKE_Q(wake_q);
 	int res, ret;
 
diff --git a/kernel/futex/requeue.c b/kernel/futex/requeue.c
index 150517b9ee6d..86e8d94e70f3 100644
--- a/kernel/futex/requeue.c
+++ b/kernel/futex/requeue.c
@@ -57,14 +57,6 @@ enum {
 	Q_REQUEUE_PI_LOCKED,
 };
 
-const struct futex_q futex_q_init = {
-	/* list gets initialized in futex_queue()*/
-	.wake		= futex_wake_mark,
-	.key		= FUTEX_KEY_INIT,
-	.bitset		= FUTEX_BITSET_MATCH_ANY,
-	.requeue_state	= ATOMIC_INIT(Q_REQUEUE_PI_NONE),
-};
-
 /**
  * requeue_futex() - Requeue a futex_q from one hb to another
  * @q:		the futex_q to requeue
@@ -801,7 +793,7 @@ int futex_wait_requeue_pi(u32 __user *uaddr, unsigned int flags,
 	struct hrtimer_sleeper timeout, *to;
 	struct rt_mutex_waiter rt_waiter;
 	union futex_key key2 = FUTEX_KEY_INIT;
-	struct futex_q q = futex_q_init;
+	struct futex_q q = FUTEX_Q_INIT;
 	struct rt_mutex_base *pi_mutex;
 	int res, ret;
 
diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
index 2fa19d9d008d..29c0b4beccdf 100644
--- a/kernel/futex/syscalls.c
+++ b/kernel/futex/syscalls.c
@@ -247,7 +247,7 @@ int futex_parse_waitv(struct futex_vector *futexv,
 		futexv[i].w.flags = flags;
 		futexv[i].w.val = aux.val;
 		futexv[i].w.uaddr = aux.uaddr;
-		futexv[i].q = futex_q_init;
+		futexv[i].q = FUTEX_Q_INIT;
 		futexv[i].q.wake = wake;
 		futexv[i].q.wake_data = wake_data;
 	}
diff --git a/kernel/futex/waitwake.c b/kernel/futex/waitwake.c
index cf18309e5770..1463bf964721 100644
--- a/kernel/futex/waitwake.c
+++ b/kernel/futex/waitwake.c
@@ -701,7 +701,7 @@ int futex_wait_setup(u32 __user *uaddr, u32 val, unsigned int flags,
 int __futex_wait(u32 __user *uaddr, unsigned int flags, u32 val,
 		 struct hrtimer_sleeper *to, u32 bitset)
 {
-	struct futex_q q = futex_q_init;
+	struct futex_q q = FUTEX_Q_INIT;
 	int ret;
 
 	if (!bitset)

base-commit: 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3
-- 
2.56.1

