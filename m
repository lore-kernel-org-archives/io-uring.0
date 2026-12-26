Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255022;
	b=fqrb7GPC0cpsFUX2nCFDybAKfIZYkmSPM9VCa6DHXzSVnme6O0d6AIenA3Pa3M17iV1T
	 pQ6596lzm91vA32OSvpQ8FPNTYkoqSPIQLokdMYaVvReb1UupdHsszwshVpUI8AfTwjsq
	 MY5f0Ql4co8BTlFaSIeXCnQUqRMD3SOIqbFebdAAWceEvdqLi2BCaVZzqexKSpJyY6dDv
	 06FebZWqOD7w/69H+OzN2PrSm0q+LKgcX8pOt2iA+/ejD62tzcp98l0gF2jwBkLHrft4g
	 2xpKorU6/zdRTO9QfSsoGm003Cx2yCcwN6wVK2l2IBqd69sM3S1LBri34UeoJc18pXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
	b=As6pqa/hmvsNH09DQVzLd9+TrlcTph+RWQPlta6MSuuqcuEOjwIBcmi+xY1VqfI6dxh7
	 mEEJ1u6TICS+/sY8Rp4m6Vc+neyv/yNh5WAL9MwDk7ycDT6xw/zi4rBTNIGfwFCLFqB7s
	 EPINB/SaF5y77UhQ2YlDPDOArNQnjMF+/pxP9X4X/oTp+4/P0uCELHKxDSFvcWuJks0k3
	 H+D9BzQMP50IH4Gz3TWgPt4bvwP4NGwxIdzE938lPHFGMBLarNLkwb0yzsFspTuOm4ww3
	 Wjq6omO9sAwqKYgzw4dzk99ZiXVhsclQpwKau/fijeGnPVKqHiSwhu0IA9Ju9C9w4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kXdqkC0Q;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91039606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91039606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kXdqkC0Q
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57297329b3eso1826020b6e.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255021; x=1798859821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
        b=kXdqkC0QzwCoHZKJBQx0GFFcdpD8/tXC8bKVhatoriMH8c/tk3w5SZiPhyu4eXOZWH
         uvVDYl1jdQHxJoO3axkaZzbraM0k7JbCT0UP3GRKU53AkCZSp14iwSRc+Tac5v3vJPMW
         BlvYz2opfUbL9K8lOCxURycuRlyOLMlGZTHOmpVCay2CL3jr0XAZuekSShitn5360xcX
         kA6PdCU4fQ/91F7ZU7hAuqrnwJBNY4XrBRa/T+HTrtsGMAUG4XLQtxB3qQ5yD0i/Iegh
         vAhWVrfQaSZuL11Y1OIV6FXHdMdIA1JxI8I4Y+KqV+PAeKwhejUIsU+0PmiLkf9UdhLn
         YBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255021; x=1798859821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
        b=KT4hq0To2g49g00Hd9E1WRjzixppIw+Frch+djSKOkQJKVQmtGKR24558/9o+qnDjI
         QMMKXSsjONqS3xnun3q5bOuC+TmtjGXee31Xd0/pVJmcRshWpWcGfkag+vAavPeaFCzP
         SjhNDRsMEvTMAaw/rT+TjVVEggHH8ZyzwN/zJfM2t9lmSUdUgQSUL3MFH47veIVRC1MY
         +f/lPY8f29wbamrdwYYmR0nZwBanPArv2DlQnsUFhkDIldeMYhGC0nDyCwtGtp79QFB+
         vERSsehZJkmnTOi8gt6HHdFzXK12XnquEuZugBpVTeMUgMcRT8xcaI6TE9ZkkX4oHUlV
         8ccA==
X-Gm-Message-State: AB4q+uF2R/twuo/wVF+jI9GB0I3fxOcMXnysMnoeFUgT7WKTpAQ6za/g
	ozmVBMt+aK/6Mce/anN3q71yJVGcWNrx1Ek+2blgV9y6kXxOlRk14TlEnyFUzZhock9zzAwbSSy
	POeFG3m0=
X-Gm-Gg: AZFdTZc3Wu3mAc6kdIjyirX8ovGm1OU6KPwVgZxX2WvzrB8hrU4imTzUI6Hz/e9A9pU
	kkV6g/Xh3rrmWYQkZE0EP/D7d63XILDngtNhCqIE5DUj1+zw0pI18UrQnIwt7PZ47p1oIp1mDhV
	qRZOFCLjJRm+CSN+YM5KxEhTJCtIYvPHcnUtVMBfHCxgmQCaDyq8NNf7ny8LC5rsyIvikzgbRzz
	U1g7NL/l27BVtkmlQFRMHC6RhnxPTLy1gXU6htDLJQVIW6RE2SKV3h4/9eIWdpQGZJJXKXiuZIq
	zX+6ouNPiTv4Ci8eGIuY0cnoLfWPa3zYFbybGcrcV6IH8vbuCGBHHNtSTHkHfF059vU9GMgHj8I
	D+WSmyZTu9tjbo6mPnfgngjI3mNf4NnJVq/mhq+YsBXIFbKIJ2TmA+wjUhrlkWt+DEMFMvOj6KD
	mcCDtpFm7N5Uv6qCKuLuDYVsQ/lmidosBsI720SY7YsgBYOh+H+EIO/5L9fdqfTTMk+Dz0fg6HN
	2wBjS6t/T/VJ1CVo9urDwMVE7oCYfyHwkpRcX5Vfe2DAEF0DFcP7o5Sm9PIzMv5vkBZ7jQD2EPg
	NxapA6QSMqUW2HSi9e6fL/4JNU1Rr+b3FjZUUMnfk7OIJ0pgUhoq71fW3WlXpYqDTpLrtTP8lds
	WaxDCcu42MPTKLN28HA25CzhlMH9mxRKYdm4mIK3YC5Eb/twbKlYnOTzQtw==
X-Received: by 2002:a05:6808:6616:b0:4b3:8d45:aa2b with SMTP id 5614622812f47-589a2728f73mr12472482b6e.16.1798255021643;
        Fri, 25 Dec 2026 19:17:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:17:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 2/3] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:49 +0000
Message-ID: <20261226031650.3147419-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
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
[axboe: 6.1 has no io_uring/memmap.c, the code is in
io_uring_mmu_get_unmapped_area() in io_uring.c]
---
 io_uring/io_uring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3464997b90a8..dd701b3ba6a8 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3346,10 +3346,9 @@ static unsigned long io_uring_mmu_get_unmapped_area(struct file *filp,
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

