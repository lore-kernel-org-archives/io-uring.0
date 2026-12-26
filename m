Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254992;
	b=aRvxVppMpC4aG/4Z/zSMOuzUVwNnOkquqaAL/0q4IUK2Pn9SZWK12wwL7sTJWtG2LrpD
	 WyzzITGpP5ByF6WU6aF9BGWgoaWWmZCZXvWK2cIMdYKf3TbfgcE7Qpkikep0k1D5eHc4b
	 4WD+F/qM3+QTBUvZv+eH2L/ulGiMmOEVfo/Qj3X/NyeHY+yfZOuoMvDRnOPVAr7eNjer3
	 /53IUlLm9W03jBjNyTGdq0jpWOJwgemPy8OUow/yQ48TvcfX1m2axwMsuybuyXY09FgGW
	 atQnFEBBP9j03qW60FuEnlkW3HU+CJ2fMMWMgS/ONXzM/4ily7f2Ib2rnJlyhX/wODA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
	b=qjOEYFQrMEScxM1/I6HE7dL+aXj4Syi61CkEb7jB4091vt2zvoXQS3xDrfxDqn1D0KAd
	 jaObNH4kUifKRo7AIfiT/ohZsMqg4my6VwxvZfzi8FxRhai5r+ZRG0ViwmkUsE6nKYrUr
	 1tkQobvsK3c3vgvz6PQwJCwIr7o2uoamS46NoQ+p7PmMFnr3hXMO5bGoRowMzsllfGN+O
	 f3pbEp/KUJWVd9POWjBL/J9RXj0cp4x1Dhfal+NxFY8r9OmhMVFBv8i8AI3qKpqfzedY9
	 qQUqmNr/q2Bf0pPNi5csysPKaLymJnnqeeIz3QCNcmW0fWB4g2KJJu+90thaexAn6Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sD0PM38E;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07781606A321
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07781606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sD0PM38E
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866709790c8so2068236a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254991; x=1798859791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
        b=sD0PM38E2MA4ZsLaqgXe20JtOEKmSEDbLmIAq14uSUAkfvKHDb5d86prNwHGG5Vz19
         ig3eCKfXYhjkhXXQ+I3wEcPstQqoGAV44SiYks5UVAi0VkGUoFP1bSMHjKtMn52CdiIe
         b5HzvJbs9jxw1kh8SGB0O9Ze5u9L9bkX4r3p+FCLbqOaC9nF1W0cefWEsVRlf0FnLpjf
         tKYFFwR92IKQn8eQADIhIU1kbtbLQY9VNutcbs+wRSMVTiJAQ0yf3SigLqtuoo1LwnEy
         fENF5gA8odCpnd2d1camwJt2pAECd1pKKPe/ggfQUHU2UdzWY5+YQB/O8V3pWamm9kkB
         hlkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254991; x=1798859791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
        b=PlHb9meq7r++v0iMrqlJuKPQurKh9x+ANDg5/XkACMEoKe2dyqKxO4yUsQrTEHUQE/
         ZLXDBHfB6KMI4d1b5Iy8JOpczArKweQ6JlgtTdOmxZqUxxZ/1NLPXNOygztb5ODotaaM
         v6Fd0vVBzPAoMKoxPBSq96AyvBS+FeV5J/LdG4nr6vKg+Ow0i0koMwjwaSOvvu0yHZNV
         h/a/5aFrkxXrbhNP5QMdM1thaba3ai2UYakNLdcmjcNL5ao4HFaFDIpMbg6rxNXxIiZC
         KkReD+dgy2IOZX+VMceneHaMi1s6cf0fLgCGypO4ZYRPpsIP/0BptbCj5kCSKEWENHEZ
         5Myg==
X-Gm-Message-State: AB4q+uEb2OmSpbmcjFWt4tSYFSB2/zhJYrXtMqsLGVIh7ssx/84ppNCC
	yncpGtGsKA+EJsV+fADFhcOma7SU+xWfy+YSOJ8phBn8sgz/HX2VxnPpMcKQ2BZ9CFs7fRnXwu+
	uV6DCAYk=
X-Gm-Gg: AZFdTZcjlp2QGjOt8WkKpYHZO30bg9zG8P8dL99DcPkAForwpk7fYm50A52HZ8Wc60y
	2o0qBsKSP05AH1XM21h19SJzm6S9WAYi+8xVIdONp5uu1fLqnM6++OGKCVop80l+mXktMsuNLtg
	M9Ww4FBYn/Tmh4WYWrZJWa1ceMVrvKGj7RW8YRkYgt9C++BIA/TMjsPKm9Qw4G2YUHQQYiYZqiE
	Q7pt47Y86rBkhkR6tgbgeFgGWVGWAMwgaxHB8OZnur3XMrtCEBSO0J/PGcsiF83ZToCjKjJ9DVQ
	ehQ2BwPElQ1do3aAW5nNm6UXfnKTfZAJsnHOFeXT4LkzL3QimiObvBT/uuIHZekaGYf1AT77pN5
	BBCumpc9ofPupIRk1u5Pgg1JvcHVBA36Zph6Xh8iJln3k0FiYGjFz8ustzXDrIktVummUMZr8TW
	umourd5HyBKuLkSQ9E1+97IQKg/PgGlPu2k0U4L2xPC5iQVdGx1m36ua1+c66PURc8VWec0gsnb
	CF8Rhsajv56p/fKAZUSZm+8QDKe4X/F0DRNZfeyBC7A7Tk4txJxQugVT7GOm5EAoD0n6PL+3d01
	2WuyQAZMIFg2Q4oBg8Jt7qM0ZgowPqkOkBnb5MfThFhAtYD5Bx1zFDzcSrVn85N6rls9OqEg+PZ
	Rhd4JHLkfg4Xy7t3xZsPPAGZtiy2vUYUrSG++1Fa7s6Zh1bEveAyJtcXSng==
X-Received: by 2002:a05:6830:440a:b0:866:9034:3ac1 with SMTP id 46e09a7af769-86690343c41mr10127898a34.24.1798254991118;
        Fri, 25 Dec 2026 19:16:31 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 11/13] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:07 +0000
Message-ID: <20261226031609.3146085-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Colton Pawielski <colton.pawielski@gmail.com>

Commit cf36347b28964970ab03c4441678da55af26ef65 upstream.

io_uring_get_unmapped_area() gives the architecture a NULL file and
MAP_SHARED so that, on CPUs with aliasing data caches, the user
mapping of the rings gets the same cache colour as the kernel's
mapping of the same pages. The colour comes from pgoff, but pgoff is
only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
it is 0, so architectures that colour shared mappings by pgoff (sh,
mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
mapping at colour 0, whatever the colour of the kernel address. This
affects every region mapped through this path: the SQ/CQ rings, the
SQ entries, provided buffer rings and zcrx regions.

On an SH7751R (32 KiB 2-way D-cache, 16 KiB per way, 4 KiB pages),
whenever the colours differ, the kernel and the application use
different cache lines for the same memory: io_uring_enter() does not
see the SQ tail the application wrote and submits nothing, and the
application does not see the CQEs.

Pass the kernel address as pgoff on every architecture, as the comment
above it already describes. Nothing changes on parisc, which already
got this pgoff. Architectures that do not colour shared anonymous
mappings ignore pgoff when there is no file.

Tested on an SH7751R (I-O DATA LANDISK). Before, NOPs on rings of 4
and 64 entries did not complete in most runs, while rings of 256
entries and more happened to work, presumably because their memory
comes from higher-order allocations, which are 16 KiB aligned and so
have colour 0. With this patch, rings of 4 to 4096 entries complete
batches of NOPs and an IORING_OP_READ with the expected user_data and
results.

Fixes: 32832a407a71 ("io_uring: Fix io_uring mmap() by using architecture-provided get_unmapped_area()")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
Link: https://patch.msgid.link/20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 6d151e46f3d6..ecbc2d66cc9a 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -306,10 +306,9 @@ unsigned long io_uring_get_unmapped_area(struct file *filp, unsigned long addr,
 	 */
 	filp = NULL;
 	flags |= MAP_SHARED;
-	pgoff = 0;	/* has been translated to ptr above */
+	pgoff = (uintptr_t)ptr >> PAGE_SHIFT;
 #ifdef SHM_COLOUR
 	addr = (uintptr_t) ptr;
-	pgoff = addr >> PAGE_SHIFT;
 #else
 	addr = 0UL;
 #endif
-- 
2.55.0

