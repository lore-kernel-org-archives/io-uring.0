Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834320;
	b=lAY46eIjerZ0hTsmM/5mlxwM7NYpHnCMylB6mAYzkepMkvas+jET0J0FjGW3CtOvNcy1
	 tL6p9TrkYH9mI0zS4Af7uXU0lCjcNgXS2/kJHtKqw6m4YQqN/ODe2l0qEt6owuZM6rxr0
	 mf/hP774Gx86JIx9lQN6NjTE8uan1bsveCaNgJDQUL4boY3e0Rrx/bBv1xYbSeM6S09xH
	 +UpagIvQFFcJ4jXUzMT3k/nM+wEib4kZFf1ANTNc1RrZOGa+KR/w1JzSvvKA5e6wSVhTc
	 Bec3AZScB+AQETZ8RnOX69jhTBlMbYUk2O8ZHtqtunrh2HiGa/LF9wgyL3j25DAsKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
	b=pCyFg2lfqkCJTlC2GI7NvUWbDNHovGErIQ5Nam5B2OOlrebAlVZh6E5bCqxiV1P60CCG
	 nog4Cj6QKZ5pqwoEsc5s0gq5/Qkh0fhrhcTUUwE9doCfbNpD/SuvNx3tO/ALHwJeVpO6x
	 BV5D9u2EdtPuSIe/+U5UU04MxcYGRNhsjYaZmxvxZQL6xlqlBurW1kkVy8wrQ4B1SYiSP
	 /mVTHZ+1SiEPJnuWVi+xs6IVe7G7P2cchnw/oMXsQJ6z7Wbxp+jpt4vjI2qsCsotbszlj
	 RoOMk7LuBBMOvWNJYRosRrqRoQphcmVdhTw6NdYWMdwREaGBl9VnXxAnkKfQ6Y9ty3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z13TKt+C;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E7A60A380D
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 16:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E7A60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z13TKt+C
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1040599a12.1
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 08:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834320; x=1797439120; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=Z13TKt+CsXTvAfgVX0bdiUs8j40HqGVITCoLVXRlGoRtvZkxiTJ8a91oUFBpxqMWpU
         fhJVqiP/buLy8Nh7K7W8GzceE0m7AuX5Et4L2S89ao6dHdx4WL9mqngqahmZMfZR6KLH
         oBqi3WrOT0bLf5LK6AZZY1Kisq/5nT7UFxSAaxZs0jK++SyEUu0aSURgVpi62SC/FPc0
         4HeO83Fcd4HqtaNStG9KRDcqxy3V+kD2m95vXuQnMaUPYTI5F6MBS4I4jt9qhol34pKI
         X+/eitj6Wii+MFmfd9qUW+J1070nPA3iembqviV741oCWlTpLoxln7cIpHLQplMcV/WR
         kzXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834320; x=1797439120;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=pWYeQMJgCivErgZfRZfOb2NgX+7StPupSYEdeUI9AGcpTDdoVCAoEwBUJMQA3x9M7z
         dJ5m/PrLNBKloL18Tme6jhHjNTiCnKs6H9KIUfjbXu/i85kzKvIKUS4dqnygi1Q9DByU
         77eK5JZZ6GuYlNvHtR3EdWj9QSfSMdfhurzEVhgxfka1zrCyhuqLIUZLrTkl4uL7XTL1
         MvNGrrpVBQp3oFOpwFcGDhpHzJUHUWHBQgsFKvZ+/8QW6QrQmd9E3XDvImix3k6qaAg9
         9yDw7rX/7b/wp7pSSmctKOQLBikE8u3ycU3kFacuiyioZx4+ZwviloYf6E9qy2gj6BBx
         qDjg==
X-Forwarded-Encrypted: i=1; AL+hErEfmgm8LSJbZGlm50gVmNVvVAZhn/Sp1aQQ477FdP0WisRBjGzsRNFF5NZLpGEpDv3EL0pkBYpKqA==@vger.kernel.org
X-Gm-Message-State: APuU4Z++RzTOQXHWtmn0aDLhWF/TIvQVu5hz3N7T7Ig2up5cLbgbJt/r
	SAlUAlo9zJo1UClYc6TM2WCD+YFRhFNwlY1N3WusvcX9VJhCumig5/KvS5bGilh2GhLExeFwGlG
	WHZNBvlax0EuhUD0AWvUr7Q==
X-Received: from pgak4.prod.google.com ([2002:a05:6a02:6744:b0:ce1:6561:f5ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a98:b0:3e2:6f6b:467f with SMTP id adf61e73a8af0-41c5b2dfc4fmr3776776637.33.1796834319551;
 Wed, 09 Dec 2026 08:38:39 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:24 +0000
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
Message-ID: <20261209163830.476066-5-jthoughton@google.com>
Subject: [PATCH v3 4/9] stacktrace: Don't unwind the user stack without an mm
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
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

stack_trace_save_user() only refuses to unwind the user stack of tasks
with PF_KTHREAD set. It used to check for !current->mm, but commit
7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
switched to PF_KTHREAD, as kernel threads can temporarily use a user mm.
However, that doesn't cover all tasks without an mm:

 - A user task that has already gone through exit_mm(), e.g. when an
   event fires from exit_files(), exit_task_work() or the final context
   switch in do_exit().
 - PID 1 before it execs init, and usermode helper children before they
   exec, which are created with user_mode_thread() and don't have
   PF_KTHREAD set. E.g. booting with trace_options=userstacktrace and
   an event enabled with trace_event= unwinds PID 1's "user stack"
   during initcalls.

With the ftrace userstacktrace option enabled, the architecture
unwinders then read the user stack without an mm. That access does not
reliably fail: the user half of the address space belongs to whatever
mm happens to be lazily loaded, if any, so the unwinder may read
another task's memory.

Use is_user_task() instead, which also checks current->mm, as perf
already does for the same reason since commit 76ed27608f7d ("perf:
sched: Fix perf crash with new is_user_task() helper"). This also stops
unwinding the user stack of PF_USER_WORKER threads, which never run in
user space, matching perf.

Fixes: 7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/stacktrace.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/stacktrace.c b/kernel/stacktrace.c
index afb3c116da91..f96a5ec12f6c 100644
--- a/kernel/stacktrace.c
+++ b/kernel/stacktrace.c
@@ -228,8 +228,12 @@ unsigned int stack_trace_save_user(unsigned long *store, unsigned int size)
 		.size	= size,
 	};
 
-	/* Trace user stack if not a kernel thread */
-	if (current->flags & PF_KTHREAD)
+	/*
+	 * Trace user stack only if this is a user task that still has an mm,
+	 * i.e. not a kernel thread or user worker, and not a task that has
+	 * already gone through exit_mm().
+	 */
+	if (!is_user_task(current))
 		return 0;
 
 	arch_stack_walk_user(consume_entry, &c, task_pt_regs(current));
-- 
2.56.1.987.g2ec0ab4260-goog

