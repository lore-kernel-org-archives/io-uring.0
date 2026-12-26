Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256581;
	b=2Zs/gl0ABDox0FfVX9CG14BbrqyHgqsJzCwpemXM3xlqSdJMQXesF/hYAKSG3kmwZNy/
	 3B9IPG+G6Tom68FuOzf0Dgv2PmtZ1cdt+3CcwovcnlLJB2tVWruYptpqR3UkVlL3IzY/m
	 Ze+HgYmCc/QBXMIp6tsyzivy1u1G6zS19GugTDoJWvcX6QPNNh9yK3E/WRCJYr0UC0D2p
	 1iJdj7pLHcatkz41PJBKi2ugW7FH4UC+0WDw2lCN7CPPhMZlrs0nVgwoQf5uFy0gzNmVU
	 zItOfb2xmsnU+lrm9vJh3CZlkRyJNUwq/j9xL7WUUmEg7eqi4FtfwwblWDnnbYHfAPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
	b=uxoUBFLARVH2piHSapCOcxCafEog5rgHS4swdtvuy/N5Jl9YzFj0sL35wpLiN8iRkRnw
	 +3BSBaOvFFO3js/Kh4gXVuqcWBZmjmF2i1Nh6WR6pd/5b31s3j9jb7NF4bdbjc9efyLtI
	 2B4RQncgFVDRMuuCOPwCau+77ywnI6qHUxB9+0EGwqAayM9RolfsOc7Klk1l5ovH+TU5V
	 uYlzQn1YeGN5GONIDS0mLTbszf6xtshJA9hDyrHC8znjw2hIadfRPnp+xQzCTvEFEQLdJ
	 OBz1YPmrQjmx/jBG7OvaGS0xZUKq5pX/9FaJ5N3psyl6UAQ5nD2R8W1WmVyr/fjvWYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yVIN+uT7;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CE0606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yVIN+uT7
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866154e7ca4so1385719a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256580; x=1798861380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=yVIN+uT768RKgiSTfuJ8Ye+pSBplNJfr1tWp+17WodMyZag4k9bPj/Pd0zoz9tQXMH
         /i/UP/PZLGnYNydj5x/bViGIuKh4FReFI2AnocISb+BDXzKHw7gBTQZOTni8h1uv5Ek5
         rcFiVQtAd+gq1sp0wRhzA8VzjDTKTLhDF03Enr0Sjh5vEdtdmC4V5eZPZfV3262DX6Gv
         +6rjwvwCFr/2szxBVWDdObFQ4/gENO3eTzbs5DZK4O/fYVB7HcIir/9c1debzeDWNgdn
         rJdXYTrE8zETa2yUJrTgxuynY0+szlfeK2kdkRUZqefZ4/4pTabZdxY8oaYEr7BUzNq0
         vTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256580; x=1798861380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=V/Mm2OrnR0vgTlhNZoVjCa+mwWqo0Cb+aKaLyEbYX2IkIXWdXG52UoB7kHKcGr0uI5
         g1L49/mXcLRSu5O8+zn1Sz9lyp6WFyv0vC6JxQ6938o2IWR1d1g1kP/M9lZ6f3Jj3b1s
         9g0n3p3XED+NIagokC9Vkcqm9hTHdJvhEWS+Xj5zkCoZyM4heDWtMHNvX4dKrF18Tfhh
         lPoYzajbtVJCdV7ZwcRRz6JHjzbo+AYnqe8p6R/eS4R/od1/X+iMa6V+WQ/X7GxdPTcm
         JrOQORmOok1Ryaxhv5LfzPnLBUcoGKR3OER+xo6P5yFbTZPps0z0oTdukQ7oRHuQxXIc
         bFFQ==
X-Gm-Message-State: AB4q+uGAi2lz8DwUDRQh7WYX/5bEkTxumy/owFi4bdw6NPHQbXbuCLrH
	xbRe3hEFPaseUfcTRmCr02Dv8dwzjSmr5XK9GTJ+8dwe3ZuF0jh25Cu9K/4WysHkW8o=
X-Gm-Gg: AZFdTZd6ljHGTm5hDbJxuj2kz8am8/E9XgvuJpcvgR8XFS2SuDy5XwAbvZSSi8tZnV1
	J5TKtjH5NXVTUX7kF4iBCVc18r8oliMHKY+xSDu39oGucehD+hp+McwV91kJd1aj0sQmwG+cacm
	Wk+sqN1ZP0NBIO0MU+2n0QoK2APSdHPZmkp3xYosJegSs3pquD3+yO18MPynoIOUPa7BihOZa+G
	+09a4af+v6enAlx0x0EffxBn6z4iU0TzhAAFSwB53zrre4YJpdNHS/+ZR/51Id13dq6kCG6wnE1
	38EJD5zft8NQlErEl5iOOOfVAqQPsN7oUJYiQ1oLvWWSXgWfu75gs+gNzawW0v1lUXWicb48BX0
	Vk7cgrCIYHgll8Myw/tGbpCCQS/Aaq94MO9hyd2CIuWITUNr/6zx+ZUOcKtWAG+oyAqAhBM9JIz
	lAaXgCLgGNWBGN0+aPiQ6M9tgzenuxRBrFXMEpCNDS7IiO81oTwF1KEhJ6acTmeM0dIDFQcYA+G
	8Y/NiR0wkO2lAWiTNiEoAdHhEev/BdGFNY4z/uMNviG5Jn3CCMI4THiraioeJ7z29pEeInVYR0w
	6FCJO385CyCo/MmRYzPwUSo0RHaWJ8k2heyWYU7k4iPES5BCPRrsXRQOYAgNMPoT6E21cTyZrz0
	i1buOalVdhg7F0ElU6O5wo7P+6OBcumPQccjYiLakJj54ruXAycDHexvPrw==
X-Received: by 2002:a05:6830:448e:b0:866:6f13:a5b9 with SMTP id 46e09a7af769-86684040329mr10379584a34.19.1798256579885;
        Fri, 25 Dec 2026 19:42:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 13/24] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:42:20 +0000
Message-ID: <20261226034232.3326424-14-axboe@kernel.dk>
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
index 8d88fc7221af..630eb60acf1f 100644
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

