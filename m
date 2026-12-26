Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254900;
	b=kASNE2UAOZCuhqS51yYh6MvZasl6GY8Y0SBOpxUkXcXCfyFuqKUVKy7tTdzDiGKbZ39e
	 VDUSS46QImcgPu/vv4psv3X7cIyiCUdqCtJPX1tIP9EWLa3S0KIIZcgm42/i/T2mQe2aA
	 3GNlSCrV7fZSpN0Hik7MiUl+PSEOhEffKAaVVEwL+CHxleWUKpMpcF7CkbNDem5nvi8Lp
	 Omw93ZFJsIkOsmghpENTNitdkU4HgAcKq95aEk5qwU3VrnnEyQwPfQqxaBea9YszU5E26
	 fWBySPvfZ/SatrMM/i7l9HSUOu0TDPeI/68qE5tK+IAQMpO5WmSOIp2H2aNWmC7fj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
	b=o9GF4rSih+c4pMbfVgEF0TcnhnKdCcBcjMkg32Qf2XQDZf6AIazSuOSMAwzDNI9185g/
	 ST6YbRja5Uuj6+ZOrwPeunR+pdSPCDy18V/3UlpWXUfR7RKeo02d5gyxLapBPNwBJKjfc
	 BpEa6KKdcj4dR4RzJeloY3XmIMEZD8TEpKLx5u9maszEl8bL2Bk0xL6rTfXYWhphgXU9+
	 5Wg2S+/B3wn18U1Jc3mBuXte5xLU+3l0ICnbc2neaS9OxvDzXqcs+oRzhuyL3E7TM/eBO
	 pyG/508K2ebt0hkUnjF7t9clljLtI0Px9m36nN91JHNCSG5rAjR/ZnO5Y1wSeXpCvlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OyiGpdGm;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E50606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OyiGpdGm
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-720bbdbdbd2so1127867eaf.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254899; x=1798859699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=OyiGpdGm3gsV+0cfV6RRiYG3Yspg2pHoEIWJ3Kiqk0E/W8yUaW3Qel4TnLhmh23OZn
         DEX8xml3P57A3hyTfeS3OzamverWxRBpTpbXyJokU5LMhykVorVxn/IqAlt4MYxOStoL
         bxoh2ATGDOA7/DuRs8MMFX6w3vfAITVMCaUCYeDbSMrjym+MBBzBcfnVVydzpCDXHXOW
         ziaW0rIvWDIcg1LU8X5lrPC9l5RapEcPp8nUZjfi6Gb2w154qPuXqukfqVLc/wy5yxFa
         PAMNOZE9JEa3y/fs0QWBJ/XZVlt1fh6xKpCSLM4efcX2SHveSdN1WifbKO945Tb+ZxSj
         MAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254899; x=1798859699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=gs4SqPpFVUa+PS6EB4aQOD9TNUJg2SxY9Nvh85w9T0hMPVYDo0WL6BDk8nml+ucXWD
         owZcIjOXP5Rdipy6KBKBHsFuSMiowbNzU7TNHMmvLWSPZrZ3IU/wVOV8wO0YzcBv5jvr
         jXUkIlWwYWEhS4x5ADBzM2+b/7jgQKypE+8Sdb6m8/iTA/FlHVAs1AVnu7/dUPH2XwmO
         PYvflBPK6uSgjNRxgVJMfEU+O1Ezhw/ruNcIXo/6wTABRe91lWSivaEeIZDaS67sN0qB
         Ro35qlpR/aEKTV4jOZEG26p+qUJCdLdcVY8DUFtnpvNX7TnQU2lMAvg46j5/XkTxKvem
         uvsw==
X-Gm-Message-State: AB4q+uFaBkv9+ckmdcNTRQ5XkwCfn0yhcI2PEAV9nb59qONmo9aHaWhe
	3o4rXb89Ti+c2eE+coXKCsBAYtYg7heFedHfq+YbJ9oiDvxr9tCNIpHlYoE0ChAXBhc=
X-Gm-Gg: AZFdTZdLHOGZkmtDzuteXnyH8KQD3OD02V0Dpb6DQ8qpZsY9eHZGY4I/WrEEVwltiw1
	yoQJC6I0rn2MhX20ZadD3mVsHflBMKJf5S5shrCMWyzElez2NyjzY5Rhal6ljOcciyoR5YQh1ev
	HvCr3qRmFAOBsGu0RA6P7f9GnJXTVk3+qVQra6CdEiPWe0TpnUJjiuxK0I2XqEzhODcI7oLOP2s
	8bORn6VSbCv2edIME+93TOGIyPbrFEWxG6frZO+jF+K6u//8SUwMUnVxcKw0AwpV4DA9yj7MnDu
	exu5kZLjNbuSdOXdtMxf6vJuSZywwZ3vOlOGKy9EDG/I8AJifmHXlR71M3U8ytA08KFiDqxLMrS
	kqGfmYBpHRsmNAdL4/61wqjuPfb1MApjnP6owEWmaMus6eOY776N0xscCWGTktmvXL9bLOqMHHT
	1FXZMKz69X3oIJOz0hHyFXNjxHvxvCqAczSclVlYmnW41tWTx/H3aZ9VoNSZym8McCDdbK2c4Nd
	tNgXo3T9NXbA5A+xdn5u4KePddDUEHcFZGDO54WDweUKrkf1aWRtNPzzR5YALreFx5JOwOWx5E9
	MgLswuxtRBevbeWaH/zJBZKeJw/5VHEW+sNx2CQC3EjcZ+WNIDGp4j2SDLOquDNrbor8feLLaLj
	/h1EVedX0rAYFIure8GeTZyFqHiCPUIm98Dqcp2Ktc1DxvipPqVEcad+4a8E=
X-Received: by 2002:a05:6820:1a05:b0:71a:de33:922c with SMTP id 006d021491bc7-73ac61a937fmr9508816eaf.45.1798254899514;
        Fri, 25 Dec 2026 19:14:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/21] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:14:24 +0000
Message-ID: <20261226031434.3144574-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

