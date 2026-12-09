Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834317;
	b=ZMsP41S5zs1n10bVTDyTbAwDeGZtAaWfRQEYEnpb/F8CPaQ8SjBkCs2g6ceE5bEemeMx
	 T6lBho2criL9pmTTEC8TpoMft9F28y45j0vDtmS+enxOVTftzA0BTyUk5EPmaG48wGHoH
	 XWyAsQk5HtvX2fXCqx7XjJB85msLQflTRfrrDJE25zdOlVvRHkYobtxttDw3tYAYUKWi9
	 ooP+kamqoS+ybjCaoDjyCrYYRjk5rb0Jp+FTtLvLycO0YrOUlwNwx1qx0YqGxv8FWxaEU
	 sxWFbP5ApnKzkG90Qy659ZDC5T2/z+pdkfYBI1H6xOKVIW11ckSV37gJ8CMm+TkEpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=Iwa9StRilVNhsZrfiENvj56rNbhkh4ObnLMuR/wPaqxqiswU2+7iUu9Lf22yVqVcLLrt
	 GZjlw7jT6Bhbz8C5Lcy0n/2LDFndCQKAqvA9FeNVRoXyjobioIJrj1ICruuAZfMvvQPYw
	 jkYrGr300+CMtqZbpxLe29Z9JuudtJbI61k/7Af8Q3XatekMq0lGsaKaE9T4zpGk4ii5Q
	 hWcP66PTKnpSvqYcYSoGPMbQwhE9c6CqkgDe0gCNns5GVz0ihmsKvQOHvpiQzyNU5A4y3
	 j5YpJLrT3uolpbTNW9HgF8ReEbi9TE2aIAcNH0XztEwmO3xS2QIVigvze7UnLDwgDRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C30160A2605
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C30160A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17b9759d2so15923985ad.3
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834317; x=1797439117; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=f9ptOOEhSdlxhcPPtAjczj+398v/OtGi73C9wUxvW+AJXOtgQZiQR5VQwVAh0B81Ta
         nUmJXdDkEKbetEJUyFF0qaaWqDT7mN9S/qzCX2Z0LSWsl88RFm8V3faRnRMWAVeFUR+9
         ZqqWUmKvv5tuy3lYZow+dmSnc8Rp+8gHhiFw65RpNyHrxFkhHXi67csUioLi5mtgchST
         gB0pVEjk/6JTej5Uaex0Np9FtsPdkth4Rjmt4TQxpjnb5GAf9u1K7ckd5jpLwXyOZrLQ
         2n96hLoWS0d/sKfg6+QoIupy5ixzemutYdmTTUsb4mIZNAuYZZ9nI0nvIcb9dvuWP2dH
         s5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834317; x=1797439117;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=gkC0pFfjV5ZEk7QIEFOJ1Al4ziyXuYQ7XZ0Vz1i6+A/52oxV8xgi+TUE53gD/zq1I2
         Nns67TJNVH83DDH7GslJ660gWFN5oaSdNedaXgf7VX5NJydft9hOa/m2lUs4J3yNNxc0
         PeI1gopbV+sTsQF/a6RMXPshPmc8gr+f+09sIs8x1nE+JHYCBCjQYOJjwqFYiLiZCCSX
         32cSnCGL3Ex1jfpW9C4sdYGMbkvETB4CmFvkm07bBzSM7h9KCmzINs9phx0emxVRAaqW
         CxM3dBl4mU5h6h2dSaurfzC3GnPj/CxecuMa5L/hlnvwNSFFLPYE/XMFvZWCrKLvjobw
         KCoQ==
X-Forwarded-Encrypted: i=1; AL+hErH1qnPwZC9a5IGCNnuotBNC9NVE9AN8D39F6BLPtS0p8ANk16JJILd6WsopB0kuKlH8ZH0km7Z/rQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlzNzWmEi5iqBxuV78pAvDConkmmXEqnN9l+bfABZGvFCqv/qL
	AcsG8n0vYUpYOG+SbqL8HN8xNjtoylUN96FZ1/d+9ZcWaP4qlvK6Zzv65abqx7PjDeW3+gIXp8f
	9BUqU6s7ajM5sSybDAOZMnA==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

