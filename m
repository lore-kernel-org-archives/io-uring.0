Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956398;
	b=3K2VzjrjL9SS4bTUWHlUxYBPh/Eb/rBSjIXP626lx03g90TVWMPEREdT+Vo6zR31gAhr
	 2lsxFMxz9EqxET/k6M/oANiY+xrre8gh+HPb1xt84+h9/en9NcgZs0dHaeXFXzKBxV559
	 UBcMT3mdx9LR7P4rYlCN6WO5WbhVfrQSG0rWenzfFQN5jjubYK1PBiEJ9uNDPAO8+qbNU
	 yPm6o3OJ1IM6ITiUX5p+t2ElEcyN9alSrP9UxrORrtnk0REUPFfaeieAtYSLIhSSth/2O
	 K3ITb4kFYR2xlfZlLb7x8NufaObS/jIVeau2Ok+Mpu5ftgWH8RBmzpQywfeBEACaIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=6l/3nXIub9u6qM2HocfeXuB3brFxr4/z7++HsXIUfZ4=;
	b=inikMZ+e5RT0tWnAd1iHfDSCOUQ9mPNljAoLN73cLgGxBrzXrgTiaxqjwdyhrdlNRpRO
	 95eO0y6mVcN2w+Oi/TsYE2AHuvKWpVwkGnmMpUNWOsOG3s8uMjcPUdySUH9w3DT5Tk4BS
	 v7AcYTH6tr4U+vi41RgmIWTFH95Cl68Xy+knPJv7CRAPHMebounLm3D7btkRMdcrYTVsC
	 PWO7jgUHWbFy7NZVIaBEehzTjOuJpO6OoBOoWM/HYCLOCWsmXT8iNEWKMgAgMmGqu1BDH
	 IEepLBVRhgEnKnvT9b6e4VMeHgTsZli7eU2hk9upzkFfXMz1wmSia6UfgY3/yEGcQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NiBXnVPf;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6696A606A31D
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 02:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6696A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NiBXnVPf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so201772eec.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 18:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796956396; x=1797561196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6l/3nXIub9u6qM2HocfeXuB3brFxr4/z7++HsXIUfZ4=;
        b=NiBXnVPfgpRFrxGv7ig/yvibt//L5TpHqyeHU6jIX8A6Vla4L5lrJjcXbCLJ8F59Kx
         xXwSdb35MdKbHva4XUAvgNd+6aPSxXo7lfp9UcCdTDEibIfiVIuBadbvHYgvyxQ55SAd
         fGiYZ3VsIoIwJAte0fKwqJ1MclS8ScImrB9+XQNCOdv6R5HqX1DTsN0/NiGa5dOLBJkS
         NHQSF0hkZv8SGIpJBbFqPJ5DOE9ePtQhPpT9I6XpsycHdr04bRr2Xb/4Cz67+0KE12Ef
         7KFPwR6estfvAJ40OdOFrNJXkYT4mm6STue8l9An2KgH5J4iKXkwHktydkE9Y7klHrZI
         WXtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956396; x=1797561196;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6l/3nXIub9u6qM2HocfeXuB3brFxr4/z7++HsXIUfZ4=;
        b=W6SCzDQ5L+JySqnockSgjiguTeUOvLKR/SJsVtgmkheJAjwkx24ESJH9FWLR8y6Ptg
         XOVO0NRY2kJEqM2FwPo+TCyO4NEdO+/3hsULFvYCUG8o8xcZe81iGXYdWL4SStl1mSsX
         U9Y9bX/P8cCkFUfUZ5zOvr7wWRqYpc/SjJ2Pr2wCe+l5qdrYj/TGNKk+10wBz1SKlt3c
         SKqXuhSv/hz6CeATJWH+DWrAU54WyW59kQ4BCfzbRoAfYobCS/nGAEILkEdfdauFDic7
         gAqAK3DwAyjsZalejunRfgjLnYhC4ExvRLEHuNZrZfntxVBjKzEhg5ou8tQjtsbF7MpX
         tEUQ==
X-Gm-Message-State: AB4q+uEvKi00dCWSkgaZrDekUGGlzqouPXFG454wtHLCK2Abm36C0LxA
	gI+RXcR4PFnrHvW7DUYxg21B4hMUh0Tkefap5iQcrFF22j4AOeaLiVbzJr18IhlvX8ysdQAvQ7+
	pWbU9j5g=
X-Gm-Gg: AZFdTZcRnhINU0PH0cjirehlRtDP/6sy3VuYZCUaFl5Jmj7rQj+a3eqGyKAzc9abt/X
	I9wCgIUuvEVHI36Zr5VykUNAJ/Is7a5oWR5dhMdogKN6Tjbpp4zKkYgKF1ryoekCKYLD4pLaTBS
	X5nEEJXFQ80luU8NJppytwWISssBhE5pTyQ0Gv7bfb6EiVjrLbHW3HN16UqbbMG8aG/xPP9jt7u
	o6ITcZoWiKvEmshRlKNeGYsoUrDHsYq5qsjrPs1V1kTbomxo54bnHDf//KaCKNJtrWMp5Ab0VCs
	0tCNfeinw1bQVT2M6CRzPXbOBVA4Qj7fZ54wm95S2phlbP1aO1UUnLnJpifKGpW3AngVPsZ2EFd
	R3U3HaECd94KfoihUa+wb32gJYyzgwlPJy+Ir3LFVd19fPEfqrl+NIM5hbai+SeP7UJQzHKugqL
	8q1zXj1ZTaPYGNHoe2xHE4uu9qmb5qn71HSFG+kwN06dak1KwxLTwh1TU0QIBS8BeCy4DryLPEb
	p7Ooo5JYmyGZKazX+NhgzkbOXW9ERoWawuCCDflwhWChfGLZK7PpPjPaCWhjbHYrS+k1VfCo95N
	dN/Zr7Y0S8IfpAtBV6uo0fheQP3KHr6AzBbMI4NNR2vBergghr0BBiXPgOGYUmhWRb00Mcmp+TG
	KUVQww8mRcsJNVTdaGsk+dWeLR+AX+Npn5kHUkGBwmUPDog11
X-Received: by 2002:a05:7300:1341:b0:381:761b:f335 with SMTP id 5a478bee46e88-389e7df1efdmr267187eec.6.1796956396037;
        Thu, 10 Dec 2026 18:33:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm680896eec.18.2026.12.10.18.33.15
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:33:15 -0800 (PST)
Message-ID: <6da77e0f-45f9-4dcd-9303-f16fac4a07ee@kernel.dk>
Date: Thu, 10 Dec 2026 19:33:14 -0700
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
Subject: [PATCH] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When a registered buffer is backed by huge pages, the pages of each
folio are coalesced into a single bvec, with the offset into the first
folio and the length of each folio stored in bv_offset and bv_len. Both
are unsigned int, while the import side works with the full 64-bit
folio_shift.

For a buffer that starts 4G or more into such a folio, bv_offset is
truncated and fixed buffer IO goes to the wrong place in the folio.

Since the 1G cap on registered buffers was lifted, bv_len can be
truncated as well. A buffer that covers a whole 16G folio ends up with
a bv_len of 0, and io_import_fixed() then does:

        if (offset >= bvec->bv_len) {
                ...
                seg_skip = 1 + (offset >> imu->folio_shift);
                bvec += seg_skip;

for any offset, which isn't when the buffer is a single folio. A folio
of that size can't be described by a single bvec, so don't coalesce
those and leave them as one bvec per page.

Cc: stable@vger.kernel.org
Fixes: a8edbb424b13 ("io_uring/rsrc: enable multi-hugepage buffer coalescing")
Fixes: b4e41050b212 ("io_uring/rsrc: raise registered buffer 1GB limit")
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 0b811d3c9c0e..38950c600702 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -995,9 +995,15 @@ static struct io_rsrc_node *io_sqe_buffer_register(struct io_ring_ctx *ctx,
 		goto done;
 	}
 
-	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
+	/*
+	 * If it's huge page(s), try to coalesce them into fewer bvec entries.
+	 * A bvec has 32-bit bv_len and bv_offset and can't describe a folio
+	 * of 4G or more (16G hugetlb on arm64 64K pages and powerpc), leave
+	 * those as one bvec per page.
+	 */
 	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
-		if (data.nr_pages_mid != 1)
+		if (data.nr_pages_mid != 1 &&
+		    data.folio_shift < BITS_PER_TYPE(unsigned int))
 			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 	}
 
-- 
Jens Axboe

