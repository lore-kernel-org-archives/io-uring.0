Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256598;
	b=hyLoEuwleg0vXkP0+fjFC1Z9ocI6IMXSvVYyuOxec51oBVcHTRpTxvitMem4s8acrPI+
	 RyQ8Kqqx+3GGtyJ/Sw/bgg69YKt4CHhLdNaUl2XmO1N/l0RdthRN+I/nmlbjnqI9CIlyC
	 2a3MaGsill8JswmQrzyEe5wNVlZ7WkWgXqD5O9j/Atf+OUqjBZSc4SPOhKsIwT2KvtkFi
	 M01tI1c1FTwaNex64/SUYj/vE5TkRsLAUA/Kp2Lq/+dgWYH7NY7HS0D2Sb8DrVTCbe09a
	 rnLVChaTUPAgiq9UtonaapvYRQh04rXDg1iBlEksOFvZEESVnljr9NqUhUjaYgWRs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
	b=ORhLOKYRbjJybhmQbmyljkoMvGP1CshJJDLufkQC5Bbf/tdyOyYlgacYY80yXSZU32Xp
	 +B71d04gP+4P3fRH1h81RNXh6jFfI8XgcoRhACvfzOsnTkFp3epL5ha9ovdaCxWRR2Lwi
	 XDiZ2VAWx5Ehi/A/ZnvGN50d5CKadsclN7jeJ7ffFoSfGnZp5IvRskyPxH9l5E06YcsQl
	 4qh+IMpy7NJuOD9GBcyhruyXShNzYeL3UPFoPhkiRIQfC6qth0db+onHekPRKNEnpNk09
	 BbqKHvVT8XXN3BdnifqLgtfsnSLV42R8yQdu3pxWvLVQdEHSykIT4i8paeiNGrlx0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lx4tn7zk;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF70606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF70606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lx4tn7zk
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so2317572eaf.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256597; x=1798861397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
        b=lx4tn7zkKwKQski6QHF28XGXOXcPw5zBmLa9xKtkcfJsmRCbXbwAsCVKsfKbrPDBpt
         Q8olj933JKlQvdikkBRcKNhzAcloq6YtHrxRCu5GK2gNjlLsqb89/XUVaJ75iAwKs92f
         2x5sGPmj7H3lSrgwL+ADALx+0Njxw066u7p6h1lgkTW178izFXeu89Sg8HsYw05Uf/B+
         JQv4XMyyPnFiHdfr8sP4gq8HlVtdLe+xx3D7B6czX7RcnpXwgd2mRlj5tmMPvN6+YU3u
         0XiVHKMfb9Ht1IjnAZHJa1SKkxseZMAzWXoMpC9CtLBFI2kbCYaDgz7x4kbjxMsBRPxc
         Ehiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256597; x=1798861397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4HJblED1tMXgnmCeXGS47ly/6yZY+evLjmHozmEqXM=;
        b=Hbprm2786fFFLFAugujIm/ee2Yo0cbAmFIzSacHLfV6TSjF5O3qU/P/yLxTzEX+rgi
         aVKpP3fw9Hl0ptTmecbF+SrVuohQHRaNUEF1eAMntAlO2LFF6sQ+85vekgkeDFlMxw2j
         jE94ksdpcWq2CGOG0pK3b09UC9CbfW+YL2AaaTiuozFxA3LMOj8JEbc/4zV8A4D9oMsT
         k5M+ScoIHmmxJpIVBBV/5XK0kuWiS3YyRNyU3W4JGitATlR+kiGdkrvTWN2cbsm5I230
         wK4DSGvftQfEeuAS96v4eR96qfPWksJER41ZH9tKLAROHBmbYKCXfwTdiLZgrMjuXnOs
         ZSWg==
X-Gm-Message-State: AB4q+uEZ8i15X8zoc+CCui1CeBTVVNyd4q9J/qOMq63RPM64DA+roumD
	bd4TcWqUC5gEhIQF0awMm8DpUSC34w3N44J58p7V9gpB5ed2/0oCFLkrKFzrTMP/4ms=
X-Gm-Gg: AZFdTZe4TySRtkpgtBq2qyfg6COVyQSO1veHtab5GQeTvKJJm7EmpG/byqR1/dC0hzK
	YGoOIJB/3JPW/4nneXJOu8WbZ6ieAhYQSp6t6J9hStIBU/ejK+MJtYE+vzMlR3VkGlhgQYrdwzs
	exnF7E4PQuaBm2+2IlnfkyZlq6msQc/3IpCNs50weLoH117UTii7w7FAv9bzRvRCzvKgGrXDyfP
	hnK2Tf8GuxQX/6sZu+cHqx20oO6rXITXfw5O9PC7KBhaR3ZudGym9Mbh8c/lVvOJFVBo42xulx5
	x/j7aGyXV6XzfaxFxQUQM0Qmp5LtYPhtu8UYyuK9SLNiFXBKvcNQmQTQfoNtA3hAWhCLsK1b6+W
	BCD66CvfHDo9LYMO9nJ9CVoLySb6JwgtH26H3cG22IpV+hjmxhhnP0JpJHOuHPoVhik8qFFmoMX
	pV0n0pR2tGeizfJatASCjV0Z9dAPTXvS6yNlZyI2otJUQFZ7l32CzXHWAJYkldKhsn94adbOvKT
	Bw/kaS7VcVMdaE2cwyilWHZblH1f3dvtWMpBqF+/A0gL/0lzyVNkSuWGQY5Efg05bRrWP0LuS/L
	eXC5PEVjoBECp8QWZpT7t3P0jBxe4ntf8GtvUuSPo0N1D2fMOTctOgNImefJCKm5NZal+bQ7+RD
	rSSot26Ee///V0rTg/0Y/GtosZoAl3GJ8lnuN+FK2oeJM3yX9J4AfnqCcoQ==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id 006d021491bc7-73ac505d851mr10405257eaf.40.1798256597445;
        Fri, 25 Dec 2026 19:43:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 23/24] io_uring/cancel: let io-wq finish bounded work on process exit
Date: Sat, 26 Dec 2026 03:42:30 +0000
Message-ID: <20261226034232.3326424-24-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

Commit ecb0532fecca94ad6fc2ebdf786784918b101cfa upstream.

When a whole thread group exits, all requests are now canceled, and that
includes work that is queued with io-wq but hasn't been started yet.
Before that change, io-wq workers would finish bounded work, like
regular file writes, before they went away. A program that queued
writes and then exited, or got killed, had them completed.

Bring that back by having the workers exit before the rest of the
requests are canceled. They finish bounded work and cancel unbound work
on their way out, as they always have.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Reported-by: Josef Bacik <josef@bacik.io>
Link: https://lore.kernel.org/io-uring/1797523181.64276328b089fe67@bacik.io/
Link: https://patch.msgid.link/3fb0a62f-321e-4ca6-ab84-0287c6f8ffc7@kernel.dk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 6 ++++++
 io_uring/io-wq.c  | 6 +++++-
 io_uring/io-wq.h  | 1 +
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index 3fa60e3be3e4..b262779bfc78 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -670,6 +670,12 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 	 * thread.
 	 */
 	group_exit = !cancel_all && io_task_group_exiting();
+	/*
+	 * Let io-wq finish bounded work first, like regular file writes that
+	 * are queued. It's gone before anything it may arm gets canceled.
+	 */
+	if (group_exit && tctx->io_wq)
+		io_wq_exit_workers(tctx->io_wq);
 	if (cancel_all)
 		flags = IO_CANCEL_ALL;
 	else if (group_exit)
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 044b20be2bab..f9b1eaa8f12e 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -1488,7 +1488,11 @@ static void io_wq_show_stuck_workers(struct io_wq *wq)
 	rcu_read_unlock();
 }
 
-static void io_wq_exit_workers(struct io_wq *wq)
+/*
+ * Workers finish the bounded work that is queued before they exit, and cancel
+ * the rest. May be called more than once.
+ */
+void io_wq_exit_workers(struct io_wq *wq)
 {
 	unsigned long timeout, warn_timeout;
 
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 42f00a47a9c9..4103c6b46565 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -41,6 +41,7 @@ struct io_wq_data {
 
 struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data);
 void io_wq_exit_start(struct io_wq *wq);
+void io_wq_exit_workers(struct io_wq *wq);
 void io_wq_put_and_exit(struct io_wq *wq);
 void io_wq_set_exit_on_idle(struct io_wq *wq, bool enable);
 
-- 
2.55.0

