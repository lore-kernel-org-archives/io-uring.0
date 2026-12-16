Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421168;
	b=xOmGrzTNy/JVtNafcxBQGjLBm7QfjWzAavguUzZ+q+poW7Eqxc67emTCATnm5UN/Ufa8
	 aolVfVmUZJ9xfYr9NMhoR0dC4GLjvDYF98vc7IfGsnIKltr8eek+f+YbV3pdXQEGRs6ie
	 aCEzgPpwiqm6f2OBAceuvUrL3jlFTQlDq6OaKEcXpAuWx06a8YGV4oq3uAIXKAs4OSK98
	 ljAtA8kq4JdaC0JFsBhaHYnOFEAUB8bbolkCBuC86qyFyJkFH0k+0+sNnbV+qmJRrWrVP
	 0S2wbVqRqK46DzeppF9PEkuVQSYEykf5qz2lkUTa2f/qdmKFhuv4RYsVXFUsMvQ0Ifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=h/xuHECstqPZnMih+dHLhnmc5zuPwBIxZ9/lTP36LTc=;
	b=WzgmyrTNmWFQQxa4KD7+UDaaYTCD94602QY49LcZYQOT+JLUjHURAJQopVdRdHdyuivT
	 0aLdVAfJ+yFbEg1qzH6GIOKQP5FGPJTIKf6XYFpna26HLaGl4iaY0UZbwOuAystH+Ifw6
	 IZIMkufbUVicQVDVZlwuWuIvQ/CwcfGmtmE9ka+Io1RiKCpZFBwWsDhylBKYjqPt8WII2
	 lf3kdGAD/Y+SceLBfJ90QHoIDHt2ha9k+ZNC1l2KkuHd5pmire+Jp4GlXT2KCr7WONCju
	 X79pylZSQC23mQMqEB4SA7XekdtSOMPvs4RQvbRm21KHHDSOKZRBB0UFYl/InDAG/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1GVJELO;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55478606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 11:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55478606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1GVJELO
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso10434935ad.2
        for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 03:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421167; x=1798025967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/xuHECstqPZnMih+dHLhnmc5zuPwBIxZ9/lTP36LTc=;
        b=Z1GVJELO3uUA5v14e6WONDeshmef+xmH0qfcIvNcQCYWRZvKnZdPqp2rjjyqib9EOy
         6Qn/zYDKGkkwNJ6lZxb8Rral33pQkJ+1S6jEZj4y59TXjTonDtlhggvEqRrOeIfwZbxt
         m8I5lhoxkhNHdPm5pQKIRsSegyKNwFON822vXZydhy+yy4Q9NJ2MoA1w5H6iFghToX8E
         l8+R8OeaQNA9zlc5F1N1rUZ+hmfxigMJXmGHRtSQKPKDz3fIfFW+DYc+P0EgekdXtxjJ
         hbmXxvzXp0APxRuVYT0Mh3IfKt+7L1Mi9tIVXolkmG9sM7MIn+OHUMgSP82XhXzAbUR8
         QvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421167; x=1798025967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/xuHECstqPZnMih+dHLhnmc5zuPwBIxZ9/lTP36LTc=;
        b=IL3GyAM/Toiyn9wlucqd2G1j4Bfl4BVoLRg9fHJIcAMf1wrO3ABjiWpNXjWRtzsNmh
         +AVYsXXd6HbxtyTxg5mogO++mG2tt/WIyYibJ7N4vaED6OHn29Bwr1cxXzw0NqsJP3GQ
         LYJW3co9RBWR25ImMY+3N3EgO8iFfIs8F/OhnKj5U16FsBXlwLlkRpSIk47IDrPZati1
         8xp41jOSK21P6Bt9LlvpJwxKSduvMexubGZKlRC0+4Gq5LHmBOBDu53VDaCjM60xq4JD
         XIRsgO3rKxp+bsKPfBPRcFBaJGmBRd/E4fypzLHpJzYEOV5l/+BnMZfB+cRVG3UtRX0p
         mnSA==
X-Gm-Message-State: AB4q+uEglWnZoKrWpgN6ZWQ7n8oE0a09PrHoI5hvU2eoU7iOn2inZ0A0
	VPSbmQTvDuUgmxU7DMKXvhY0gGdLA/7r/1YMksLO0BBnxJXvilqRU/pgZCl3xWIaoH8=
X-Gm-Gg: AZFdTZcUY/gf/klRAGPMfyONpz25tteh0Fsr8TVYufBNZk7DqPsRCInMi+KtV/MWzI1
	TlLvHsemhHYvTxIlDCsKKc2jBG6baj2KLvhiLlcCXxVSupwazn1X/siAfnq/zf+lTnitD1KHTnN
	XBpNSNlZqpUUdvf/xyc+5nJMkN8AC7WOKaIHpkvVhv6oSTFMkLWqVZAr1erZPIGYvzyPtmIEjlG
	hVSfHdklKIHIwAEE5tjaBOTptRrcGb8tKdWZU5H0FY12xWnTEqhnsszy6DeRW29WGOIig31nbjk
	Rpk7tDvwNGMyJAWj7SqoYUbMwZY2zXVx+3thWigEH0aDM1eWDkptiopwi1wHd11i/e6SVTT588O
	yqEYJgL8vW7OnZGNovbyZIeNiplOFJKihKGlCz433eQKHjY5t7eTHK6g79z4lWzTVk2ShlW1fDr
	urNJ2eJFQhgv93AQGs5ih0zyg9+tAgwW4vPYxkuROQHu40T8c98a7av19CqQlaLdOeBZCvBUrIP
	BEVNdiX62YU4XV91/5ifecQF9sr+gKEHf/XAjp/uQtt6IxmMys0yjkeiJ9o6E86xrhEWMag7kBT
	TpTB+R5qhczSP3LtqV/FXRSVNw4b+W+FuKTb9tPBjlb5HPw/4ef2FA==
X-Received: by 2002:a17:902:dac9:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f51f319f56mr20696935ad.5.1797421167052;
        Wed, 16 Dec 2026 03:39:27 -0800 (PST)
Received: from [127.0.0.1] ([2402:8780:100c:3f3b:e1da:93f6:1942:af0a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm44909145ad.39.2026.12.16.03.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:39:26 -0800 (PST)
From: Wahyu Febri Tamtomo <wahyuzeros@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring: pack struct io_kiocb to 248 bytes
Date: Wed, 16 Dec 2026 19:38:57 +0800
Message-ID: <20261216113857.15841.0bfe6f01@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailer: send_lkml_patch.py

Removing nr_tw in commit d46ab2c98aba ("io_uring: switch local
task_work to a mpscq") left a 4-byte hole after buf_index in
cacheline 1 of struct io_kiocb. Along with the 3-byte hole after
cancel_seq_set and the 4-byte hole after poll_refs, io_kiocb now
sits at 256 bytes with 11 bytes of padding across 3 holes.

Move cancel_seq_set into the hole after buf_index in cacheline 1,
and move poll_refs back next to refs in cacheline 2 (as in commit
521d61fc760a ("io_uring: move req->poll_refs into previous struct
hole")). This keeps poll_refs out of cacheline 3, puts the
"linked requests" comment back directly above link, and shrinks
struct io_kiocb from 256 to 248 bytes (1 hole, 3 bytes):

  Before: size 256, cachelines 4, sum members 245, holes 3 (11 bytes)
  After:  size 248, cachelines 4, sum members 245, holes 1 (3 bytes)

req_cachep uses SLAB_HWCACHE_ALIGN, so the SLUB object size on
64-byte cacheline architectures stays 256 bytes; this gives 8 bytes
of headroom before another field bumps it to 320 bytes (5 cachelines).

Signed-off-by: Wahyu Febri Tamtomo <wahyuzeros@gmail.com>
---
Testing: compiled io_uring/ cleanly with W=1 (x86_64_defconfig,
CONFIG_IO_URING=y) and verified struct layout with pahole before/after.
Base: for-7.5/io_uring at e2497e33c45a.

AI assistance (Documentation/process/generated-content.rst): the padding
holes were flagged by a local LLVM/pahole static analysis tool; patch
verification and wording were assisted by Gemini. I reviewed all of it
and take responsibility for it.
---
 include/linux/io_uring_types.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 1f8d41c..22320c0 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -787,6 +787,7 @@ struct io_kiocb {
 	 * For the latter, it points to the selected buffer ID.
 	 */
 	u16				buf_index;
+	bool				cancel_seq_set;
 
 	/* REQ_F_* flags */
 	io_req_flags_t			flags;
@@ -813,7 +814,7 @@ struct io_kiocb {
 	struct io_rsrc_node		*file_node;
 
 	atomic_t			refs;
-	bool				cancel_seq_set;
+	atomic_t			poll_refs;
 
 	union {
 		struct io_task_work	io_task_work;
@@ -837,7 +838,6 @@ struct io_kiocb {
 	/* opcode allocated if it needs to store data for async defer */
 	void				*async_data;
 	/* linked requests, IFF REQ_F_HARDLINK or REQ_F_LINK are set */
-	atomic_t			poll_refs;
 	struct io_kiocb			*link;
 	/* custom credentials, valid IFF REQ_F_CREDS is set */
 	const struct cred		*creds;

base-commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730
-- 
2.55.0
