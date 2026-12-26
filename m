Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256595;
	b=zmCLNvdwnW6O0+XV1arz1utUCFOlbzVLZ4dpdsqBsAgD18m49VAUJof64Ows9hE0O5Dy
	 CoK7x4W/dzfEZK1vkt2w19lUKcdxI4luXpBwOI7VMi67EHYIJT3YL5bFGIH3uQuaas81t
	 ug5GKQn7EUyJV9g4ffpHSBT+rJDhVeBIZmHeXqsls7IRbBI4inK2qdJ7HF/ZmdWyFZxav
	 ndFg6pmF7wdlHxgeH+MDBlZL9F0R1lgnNiqaE6k0XgWslLpymSHd2mCBxsWNg2WIoapbg
	 IENnCQkjBNqzT7ovwMHXV1M4bbeKQZth9OpEzcQA5+bWMgTOdFvKS8/FzeFQzG0UImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
	b=dFh39JB3/gLVA+DEDLw6geMh32OSu+MXv8jRcjUvPw8Q8JKVlA2AUmyRtG8uPrsK0qDP
	 3mCetKhh13gDHMNLhV41xws5uOVovRyMi/AxRvHmBaZfRTY4LNOBgZm3fDwHCgqCiQjfy
	 /XRs+IAspoizdN8AgFBMmKloRauiEWoYF0XSS884tQ/vqituM/QA7wQgG7ZzWjdRL97aT
	 QJj0Bsa9uY5KDtqEn8J03sa3EHH9yDrW55q/nexitYIG+kZ/4PY1AUBrcQEvNFm92uYQr
	 bCgazq7KvXMz+eZ/c+swK48/+cNU093pOATreIResiRD4RLExM53HV8w42c3LbhSesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="V/FO0nzD";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00363606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00363606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=V/FO0nzD
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866bde3393eso1191339a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256594; x=1798861394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
        b=V/FO0nzDGkLPkbLPyYvCnqzYQlI6WLiT8TnAU7VFz/zZZzCpwT9g4AD5rj4Ad5Pf2c
         AOxr0FAhUHRscvz2Pp4NFT3OnqtD1WAA5PbPqhHfMAUvPc9eTS2rHziPswqmESmIAd0V
         wh/FvphWYvheaaYK/k3QOaMCye49x9rKE/4eDG3Vow3Bzw9OVvhObwpi28Q75N/dCv+K
         x8WYW+cDdsy18bqsDpqq3zW2KNh/ZiEnV5aKszoB36EvVPeUac9Bd9d1RzDcXAMYJypL
         yYDg//pc7bJiujZ6X0Xu0PxOuEPnkcLF9jymAUq8MSeiU6TxJzpfqPYwPbQ124ChkVHU
         Qt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256594; x=1798861394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8Fm1PgHSYV3c8z/ZQcUE7ywvinNZDH0AFPZvitH+eU=;
        b=krWuMCs/m1oCW3YJas9pYDDTqwJgO15tK4bkZmUAOS+gwTKCc+61JOQpoc7ZMAyAsu
         7v45hLwlVRH7kXovlTul9DlDuDZ33k4ZD3iHhxQ/233WQnH7MfKhU8spO/UXzaWuowCe
         e0f7p8m7EPm7vo/5rL7At8FDPziBhUaIIeT54LHCxvDzN4LL19bIQN9s7ZQpHzAaRJep
         q+7Dk6si+/JYQlY6p0tvb9NwtXEdi0dNarSP2oW81uHiPDzcW1bATHcnxQzyFKpb4D8x
         2yzhrbKlmcUvDG8xEN3drPJTNRmTmAYGS00Osvgdg3ku4G9f4BULlDspiI5j5KZXVbK9
         nlng==
X-Gm-Message-State: AB4q+uEmqbljy/7mu9bwdvz+yJHpagtTA1gvWmbPgvvzt4DEMTjw9jRt
	CooG/KYLrh7SdvC+qzo+Cc/zDw2FfZKq/N7+RXEm/1csVLG3qwSUrSRiCL3w6H9TdcE=
X-Gm-Gg: AZFdTZeEwhtjh8XX+4dcwCcI2XozWofhDYSY47wcFVyRn/NiYixnsAYMWDqfAZwLuIT
	uGolRcI1PYfxlqG9kwoyRFO7l8g97veWTAxeR2IVvPrcmQM+14muu4hRMR2Bq6/sHNf+TJ48lum
	3BLQfZcU6pk3dmAv+CoeznB0vhvUZKSylVfPlyvt16Jxobjho9IrS6KmE0CbofZmSBgUsFdkkpQ
	U0DayJMbwyOzJDNI+yE78zAQx6dcfQ2naT3YVtMvDIhQYV+b8D41Rf3yOZ2tldlPl5FHNnzTtYt
	tCxZg4+TO3kOvCzn5V2Jmg/Sk6EQfA8c1YJhpdqyb4MRnsynWSbYCHF/ufwedkpKP2C31RNB78m
	cEQ2fUHsIT0CyHmMHme4VAoNGYAGev5M/6oE5Uik8+i8UhNLj4oba8Dx4d+ntxKa4Kb0Y+GEmGL
	Epwe+VId5v81ioDl8CyHBXYS5LhPzPfHLoAlKzp9u1MXdVW3zeZs6jvFpwh9oG7rNMgBmSyE0Dr
	/opK4GJWPs9OqAbxT6DhRgrmzJzNoC0wMA8hz3vGlSxbLB/6saIVpe1D/QIepcEydUZPVVZwE2h
	lV0wobrioftwe/xO0LYbH/Z6SB4cOmW8ZcXs/a/h27XzhCWUTlp00dj79a7IZAiLTAEB2sMJ0jP
	0ybgac6BR6dGTWc/+Mzz6aVX9mfWKB3ZwHuCCZ7RMdz5DzNOsDExgLdw5lpkZojUjE2d9lwtclg
	nYiz6L
X-Received: by 2002:a05:6830:7185:b0:866:5d64:1a19 with SMTP id 46e09a7af769-86683ff6f6fmr11518730a34.15.1798256594083;
        Fri, 25 Dec 2026 19:43:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 21/24] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:42:28 +0000
Message-ID: <20261226034232.3326424-22-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 2ae1e6590b94..e166da2d6433 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

