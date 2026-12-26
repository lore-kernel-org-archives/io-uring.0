Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255007;
	b=vUqlVg9wgs52/xHOppsqPvUEPf8lRshl+PrQDMfhqKSx+1Tk+S+zVT9/I158qbD90sb/
	 IyVRJsTcAzY+m0SEjfRNf1QJwUfO2MSpKR5IHBM4dppeT05nCMsHG5LDpM9kvlObTzj7o
	 TeWkHnLX8Ao/M4zaljyCafIQEEuq6PQB34isihBcuI9PxAR/VeM54eK30PA3i9jGaVbAa
	 p7qkBl7MwuqyvcAj0oHk0R1Mgj6Am1t+5SG/siBZRmQCBaLoHjOlAn+wpP53n2gmI+VhG
	 UP59acdMFve21kK4tK3LNQUsWdPfu4seUGhIwP3DVtW2BFPFeZAtqXeAat2XyU9EtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
	b=zh9eZ5Vn6sg5dAixyF1hrBep3mknljNNm9L1N7KZgsXSM0dmSjMtJo5xs10H+Otr5OPz
	 FWlL/D2MOM48DgHVROJs6WUmr+SS9qLPWaC7xuD7lc8xDSkxeU5sh3+NBaXtaCXKx09AP
	 us0ZDk5G/wp08mKyOOMcrLvkHn2395mxOOvv+CMYAyFwPdM+FJ281phZX60Ki/UYpF+UN
	 0S4Dman1C23vjACyuJs1BiSUF+sT4/Ee2tgasxjjLJGSBpIEhMdDhuGCS6V5xL8VaJPbN
	 ak5jVTgmWdAKncf+ulYzzl2oH56LVkYlOXpmG7TQQHu/ge+wlMbi0UiO3xhQNCwiZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jnvh3wX4;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DC5606A329
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jnvh3wX4
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4ed6d69bdfaso2358071b6e.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255006; x=1798859806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
        b=Jnvh3wX4JJ1+59Ddo3+oBtBBotnP1MciGyk/muMVIcnpF/AJEcK8GGe7gs+e4IqIi0
         JPu5KxlrxH60Wtf14C+XZf3cosYq1zpYP2cpSHOq9D8ERe2umNqj2A1BVpu+qT/QS0wM
         XUYIO7GWBWX47mIUX8vBkefBtRjDUEqgrsKdmAZn+qQJlL4uEo5qOh80uGJhExaqcUiG
         zajj7Vp2ubifkUSyU1siZGQj0XTQ/noT33ITBKXQ2Kz0mCuYr40wb6WupisgywggICXb
         GGA+aQ0R7e+jkicXx136TVaVKNJU4UXLydfaNpnLH+zbhE1LswFHAtQDxswZlJbQH+Mg
         UjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255006; x=1798859806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
        b=KIf9Rsok/uQrO9DcqHRNBJtm4Ou8wTqSMZqPyeM/JbFqD4jLmMicVkQrd/FlXaRgX2
         QIuWihbc9tXL/vEcbpxaZvJdL3QUqdTOot03YZFJw1YBVxJ0X7SllHfmz2VNfDyho2dt
         hb3ev3MXZziKep24Yht94KfHyoEes2nyGjeH5j7CQKXX9vCQYZh6MvFLGuf5fZpX0ATa
         h4pFUDb5JKbHMpWr0rBFxompDa6C1gObYKvi/BmyIV+mK1uzaze7jOUpiqJjTXEARAlk
         fBGn8bgxOEzK8lu0Tftgl0sqjnCURavN7zJ4QD3wptHonKY16+piVFcyplxIGJiTQ7rD
         TgXA==
X-Gm-Message-State: AB4q+uHCyoFpqShPUWT/Sr9OE8AXg4KxEaoJRQ3GN53YzqwliyRNPN7c
	4x94g8tCc/RbksO6TGo3TzLUhUMNApugSDMFoig2ytBj8/pT0isS02aDDwUIyAtL0PiXpFo8ZIf
	RaGpXbvo=
X-Gm-Gg: AZFdTZcVcz0qy6kHUvKoNenSPM6I9UWrQpSorWl8S7oXFiJo7r4e0VflxygTmUnODoC
	o4Qjqcmc74ulcSvrP3jV6uE2B28qtSqMjEGceDSz9Zor79zD9kAjx2HvIJ+WfxloGcQ5lRlSO6Z
	GL8oJNh002Ht0Mrmt84cqN6iJ19+DjRbR0aSLMiUSPDfhphLMjIemd9lN0tApYQDfxS6He9mFT0
	GUyw00aAbJjQbF82nuLouVvn5MoO34HhB22g7Y8974gTc4Uuxt8XOSLDQZ8Erx57RFaQpZem83A
	ov2kWQvba7Nfcx7pc3tmRqIF9aE/+vi/bIb3XlrSmQWcr82TfZrWFHm4YpKBrjP2inwZCxEWCJC
	AkJNu1G27upTBRdgBHdYxQhuflhUdzqPZIiAUcYP+h9LG6lwhBf0nhoLBUoqtjvJXUmOOTpXMy7
	yYA4Z5+EBH5Q59sO5aaQLh+BnhyIIw6yhu3/AG/kC02km1lA1jXt65pGVNT1Wrp0Nj6BnwV9Xiq
	dYflHnDMBcs6UmIn56lAkYyoq4ZTlloGhV2Upp+ZBX2zC+EHWX2Lny2VPDLTpYDo0V9+pN+5ACQ
	lYltYTvlTGdiIlTWp1teFrCU9dHwbVUExf8BsbeqWU3Zw2FB+hnVIEHvwN47wvA1NYY/1fonZdz
	7hiC/Ww7BiigD3IckPtCpooIR3fgxDHbngL8w/fnfntMC02bPh5tcSWWApw==
X-Received: by 2002:a05:6808:14c2:b0:4d7:2721:cfb0 with SMTP id 5614622812f47-589a2d3c505mr12291530b6e.31.1798255006046;
        Fri, 25 Dec 2026 19:16:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 3/4] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:37 +0000
Message-ID: <20261226031638.3146773-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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
[axboe: 6.6 has no io_uring/memmap.c, the code is in
io_uring_mmu_get_unmapped_area() in io_uring.c]
---
 io_uring/io_uring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d5bca05c6b21..9d7d09a6e18a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3772,10 +3772,9 @@ static unsigned long io_uring_mmu_get_unmapped_area(struct file *filp,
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

