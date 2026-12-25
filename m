Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219576;
	b=00dyzv7qZWAgatBBMkWke4TeE1eEZvlm1hPJFuhB9zWhnUKBKMXPQjWwf61MsIWGUW6i
	 OKVJVwPnE5kqoIKqTE5HuzHKBTaUgihduf6FEwNnG9Bsq0PlMBeCbRddU5q0QZasOdXHv
	 uxqRRzvgm5bTFQZqgHd6lriUPZv3jyYE+cehGl1w9eFSY2GeSwlAqGR3/UMaybpCvZpbH
	 E3Dj1cpbzPsmNU7v0DHMU/f4aERc2qcylvo9qblWL4BPI1c8kKsDhgqRC3JMY2sUo4UMP
	 CoEuupW77BRADmhD/HHWRhFSelLm/1BRmYOdspXzpNwKD4CHmq1hOPTpeA27MyCDW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=21a8ZFgadL+gZhhJ/t6HWtf+WVhnEVfGSVHL1tmYiw4=;
	b=ucnIafclIDfRixHErWPbWxJFAyQUkklGq5d8ov/T+dgKrDI4P+y8JKgE8aNcFvvYYx8R
	 1KfI39umCWtXoqus0QkIyi0zKnOzFTqQBkReD/8l7xhdlFr2vwmzCoZjo6/8DAUAlejrS
	 fCNayk3TFvIUPpid9OiuFeAapAUzNhwzOIhkmNAYyTUIfaCWx/jCZwsMAZFCyEG3B8W+a
	 yyhJV93S/8znpjmlMYeWHzfr1rGSiv3bo5w7/Fv23kL3yBSVRR0lNU1asiDqL4DihU48H
	 NtSVFnKu00VladPw17ril9AhSGVv3k3JcZTQSFYNJZLeShcW/wlMa0W/x8ObboIHHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fZvgeuK2;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D226606A31A
	for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 17:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D226606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fZvgeuK2
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so4982764eec.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 09:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798219574; x=1798824374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21a8ZFgadL+gZhhJ/t6HWtf+WVhnEVfGSVHL1tmYiw4=;
        b=fZvgeuK2JJo6F+uJqnJUPLQMMjxCaH/BEmQpdJaCPauG/LqAjPhStT+zHxAO0JbjJ1
         3DWLPk4rYUIP+VBYOlKu/C6rYl2VzPjoaDQqo86PcNYqVr1FDwGJDpSuGqoDQPZwfTde
         WH5yTgRhAw5L9mKQ09lRog3TgNUCVg1mj2Rirb3ztZ8umoVIbECpb/ovyvefe2TpJvGh
         53BLhvp/6ngLx4gjtkotziZDW2qHWoM9WenBubMhRyJbejyVdeFbz+eoTIsvcqk5Kgx4
         rU2aNvg6PhkcNtQqiPDmy9tcaoQ+SIml6iUkeIbbqHVkiKV5iDfRRhE3skLMDO2z6Ity
         nfmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219574; x=1798824374;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21a8ZFgadL+gZhhJ/t6HWtf+WVhnEVfGSVHL1tmYiw4=;
        b=rtk0KrSUwtSGgJK3u+oHu5K9v4iKukjW2ZEmRAd9mCaX7kCZ8PeLPn4EjZ6DiCwuHh
         lVZ+niuvzQXZ/JIYJPqTtuxwaWnVhITbOJcS63UqcHgDmsJi1hVcPTjNoGUCwDrSJ9k2
         B51OnVoQf/l4Rt4Z+/SmyIR8f/8OpBylusfd12XlzvfjNFziiqS1NlfPUbJto5gvYD+g
         APctgAAFKRjU4EGxc1RQwnCClUqGdJgzAEOYgqapufcFVgZG4lmxWfFrsAz9UErTyT1W
         3iH78HOReO7Cr5A9fis7N8nHlZk33nG+O0ngrIQX9ZFjzI6fDGfR/+HKC7Y7Ao0Rk5Hj
         gFVw==
X-Gm-Message-State: AB4q+uFTKs/mCPQ0+hnbonSxBn4D9ht9E12B67NQreQJE+1QmRgneNk2
	m0mmU7RIwig8qyB8sFexkTrY6RetdriX8Y3ITOmqagrRfHRmCY5kb+JTV/pes8snEbAnG7dtbQ1
	F5FHSxb0=
X-Gm-Gg: AZFdTZcY2hOxH5aE1iAksaWemfDPEEKzDNMocu2en+0JlA6b9qWnnQPVcrLx+Pwbpy4
	l9OuTLKKrDjjYv3iWCktpjKze7mQI8jJXUYhKPdSTSexbsnoEBY0Gy63WcP/2hazTXmfoZhu0F9
	6NlvJtdYly6ypJ9jh/r58ausLBrtB9wLUt2bmRQkm580grijfuDuJ3/3n21ruScboafNXxI6UFG
	+EqdefTKwUBZmaZCAIMPNjLOB8A2Dk/npGHCv+qYATMSlklqtGPVIZMvO8EEj9WdW8QwOYHCvsv
	eFUpwQHQLEq6ykpC9syxvX2m/uDyNBbRAXOqg8of82cx+g+do90j0GNwzro62m/MFJsCRyErChd
	RbLwsgfoZ4+EA2POAu6L9VN8ymxA2peRiXrD8MgvhZppp2hu8g8pCYH1DSSdH0HK4RwESXNgn/2
	wWsD0kRO2Z2gmCYy7hM3m/lPG9no6tbxpj70fUVGteK22uTjlkoTN3n8xrh1wD372Zsk5F5hvGG
	9DuO2dIaineygSWIBfVbQ8OTUXLDjj1Octp8DN5GKvI92x/CZx5uPZ+zKPs4eqnyQiD+nBccfAf
	dZknQd9xfF+wzGIr1rRThkbOhmzgtF+nLMDZheEl5npRN0Zd1cs9PRzC+k9+z5WSgf1F7Kg9a1E
	BxtmIbacndCl45JPdINfvjkd3ysS1c5i4b0zzSbsfq24A5Z3ZFPbFOyWIFf82JVyw84xbxV0U
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr17431219eec.23.1798219573845;
        Fri, 25 Dec 2026 09:26:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm29422689eec.29.2026.12.25.09.26.13
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 09:26:13 -0800 (PST)
Message-ID: <9dc2583f-4b13-43c5-84a5-b0b815ea4097@kernel.dk>
Date: Fri, 25 Dec 2026 10:26:12 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS lets the sender set
IORING_CQE_F_32 in the CQE posted to the target ring. That's rejected
for a target that has neither IORING_SETUP_CQE32 nor
IORING_SETUP_CQE_MIXED set, but it's passed on as-is to a CQE32 target.

IORING_CQE_F_32 is only meaningful on a CQE_MIXED ring, where it tells
userspace that the CQE takes two CQ ring entries rather than one. On a
CQE32 ring all CQEs are 32b, each takes a single entry, and the kernel
never sets the flag by itself. Userspace that sizes a CQE by the flag,
like io_uring_cqe_nr() in liburing, advances the CQ head by two for
such a CQE. That either skips the next completion or, if it was the
last one posted, leaves the head one entry past the tail.

The CQE posted to a CQE32 ring is a 32b one regardless, so just clear
the flag for a CQE32 target rather than fail the request.

Cc: stable@kernel.org
Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Link: https://github.com/axboe/liburing/pull/1714
Reported-by: Karan Kurani <karankurani3k@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index b0f73b31c640..c03b22ebae48 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -102,11 +102,19 @@ static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
 		return 0;
 
 	*flags = msg->cqe_flags;
-	if ((*flags & IORING_CQE_F_32) &&
-	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
-				   IORING_SETUP_CQE_MIXED)))
+	if (!(*flags & IORING_CQE_F_32))
+		return 0;
+	if (target_ctx->flags & IORING_SETUP_CQE_MIXED)
+		return 0;
+	if (!(target_ctx->flags & IORING_SETUP_CQE32))
 		return -EINVAL;
 
+	/*
+	 * All CQEs are 32b on a CQE32 ring and each takes a single CQ ring
+	 * entry. IORING_CQE_F_32 is only posted to CQE_MIXED rings, where it
+	 * tells userspace that the CQE spans two entries. Don't pass it on.
+	 */
+	*flags &= ~IORING_CQE_F_32;
 	return 0;
 }
 
-- 
Jens Axboe

