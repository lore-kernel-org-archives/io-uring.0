Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254946;
	b=nkd/tQS2i6vUK6TTk8dvtCd9LY5R9rAtAS6Fd7nJD8Iedw4LSC37J968PO8w3FTXG2++
	 Jpm3Cay0nZk9pO3jynRJoEV2VPK3/qOEZ1KpPnPJuRsGHhWaciBrytkrwuxD2B01HZuES
	 tNI2tWEUu6SR6Dfaa0vMdl9/OfWzuc0gd7gQ7L58SNb/rRuoyeP8vfpKp+YMZw/xHnTUt
	 Kl8d458gmIMITqooIgS0TjQIMDZRi09Gp2cIrmQ37kDDmQmELXxSXIhWcfEL4q1UPuBzi
	 YYbKCZPAZg15jRSeHT9xVk+DD2vh1tfaPEBQwofzLXGYnu0mLD5jOweUfS+25ThjXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zle2SshBCzhBm+0gk10UCU4QmUWOX8FMARUs2wc6Mgc=;
	b=q+fqfGxQ+VhGMD9C1+ZAWF84ilPfJqgCuLlJRLK5IzsmRxhbpGPZOlXAT+r41q/Fvn7O
	 7rttoFzuzDYKfW6pV8OA/eie/uUnak0iiQQ5gYUr/ma+jvgkLT/XVXcqBdMz9b5hewgCe
	 OVrtYYiLoLvZB0Q68Qk0uqTx7AzcIWOYnZRVB1q2UoTIjfLRmonFvJUMgwUyIRnFYSYyt
	 DJuCFGknf/5PhGDkwo7hHVy6oaUrv8WYWXqsW8G83bUca7/gfLgMGxmrfBWNIvNp0zwa/
	 Fh4iFo1uS3HksLT7FrJW9T06HrisIoqdCB1zEywlIK0mr1jNtn/2CWv9OuBdYDiNS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pzETc1cy;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F40606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pzETc1cy
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dfc4c7511so3386995eaf.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254944; x=1798859744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zle2SshBCzhBm+0gk10UCU4QmUWOX8FMARUs2wc6Mgc=;
        b=pzETc1cyg2cf2w3MSpTUOtMIARNWEUhjFl4wz4ei+5kBiL1zq15wPnlySY2cKLJZVx
         zUYCGkL47SbII4ckKb4fOppXylyFs60vB5DzKzJ5QwW7J4sK1W9gBfkcOInsZplU88jW
         JpS23ooid0y6rAWEPsp+aQaBuuJdcFhmT5TuzpQhlJ/5oeW+m3FsPeIO0KEuayFzfmBj
         KILjUhJ9v1HXvCIgu34I3Q0HTNqMMu4sDAkXLfTMqvHCW1Jp+6NqS/YNWUTGlOKIQQnc
         TwyAaR1FJBwAnhsCeMs/d7NrxaXmPkMfWzwO0cdGfOUvJS1Uf9+UMeXfcKhFnPA4ea4N
         XxFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254944; x=1798859744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zle2SshBCzhBm+0gk10UCU4QmUWOX8FMARUs2wc6Mgc=;
        b=FxIEKx7ot5wHjOSAGMs84PPUZkdb2IbRcoxywSPjSykjxkQkOQDpGYJdo1Kj9kCbuq
         hw+Am2mOFkOtD3eI+bvaX81Jjbgyc3+1WBfB1eYofdoLrGQSILVyEacOz2dELlfmYTh2
         USFmBbQB4OknWnNWqaeC1wJ1R/VqF//BNMzoHPygnR4CsqCgGK1tk6+mLNBcQA3ohxdi
         WSJzTIEre1ARa0U1aAq8gbng165VKeKwGSkBbDhSxWWoU6UU4MJl9vvSPwsmqyOFWfVs
         TohZNjaBG9aOKhR5wlhP5B4O8BTJkzP7SG807Sq3wpJownScfvIBCwB2tRIdDipvr3Py
         MbEQ==
X-Gm-Message-State: AB4q+uHx8k1PrWWQrTCnIrOnvDF7kI1IbY/tGJIbxECe9ByoKrZ8vA+g
	wM0R3XMdBbvHGgmSOp1k9tmthGTC/92d0H1ms1hrroE+hKkq2biMDdMAguyF7Uzyvtc=
X-Gm-Gg: AZFdTZeg4D6fytm6A5xa9p+jjAjxQvDOqLQInJWLuYpyDATP8oXeOGPofu/Ieo/hHqY
	yPbg+LW5Wa9Ooxn/FaN3cfTOkJBFhBtafZErYgP3LuqFvUnCgYjr+1CuhGiWr7QheO+rleYb2AA
	SK/mMnZCy6pH4AZs4DEpAmEGhL5VyPjBg//PAt0/TlrOdUhbuhc+z9AsA3o6w8nlZzzKubIKl+/
	o8Hr5vW+mk4o2LgUAgs0CRbtzuV1ymbgEtK23Fb3ATMjrIfbFpH/tcrHYVPsAsWD87/SfptrJ/s
	/nkiMT3Q5NJM63k3w5lRv3L49TvN77fkXVJxopgNn3fmfXMaXRrwo+N3lEDPXzT20v0Rrd4QQ8S
	hKeS4jsywOEpL3UhPajNL8ioEAyJ4ncCHTFsCVxzhPPgHTm7eGXGiq5LXAQPGbQigPd61TTPgZ+
	S1xEB5pyKo1HlPw2eH6RMuSDpZ3lOmXSe65DwOuGSTNNWEaQz1yO91X7KJ4cj9Jm2gYQKK2BohQ
	0vYzX7e+vffPXkbmhcmwrBSqoBvGLedGIXJFPqGtPO64PoXF2/9Ig+D9OGeGHgWKckWQgcxoOvK
	4q0kl31CJmRSmEffz63m94R2ZsFwRfyn8EKqGkJ6s+cWzskAKlql2WO6/d92hVZCrSJKeE9LVc3
	A5OPBjYQzRmdn16p1YU04Lhzo9z2cAchbDGeryoJ1GsMv5Rzn9JASnMsptw==
X-Received: by 2002:a05:6820:16a5:b0:727:5cf6:5fe1 with SMTP id 006d021491bc7-7396a440df8mr9132911eaf.12.1798254944604;
        Fri, 25 Dec 2026 19:15:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 09/17] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:15:11 +0000
Message-ID: <20261226031519.3145372-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 5948a295b944..f816423ccc1b 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -385,10 +385,9 @@ unsigned long io_uring_get_unmapped_area(struct file *filp, unsigned long addr,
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

