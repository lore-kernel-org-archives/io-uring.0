Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787688;
	b=MZ+A7IJJ4+zEKHc0RaBYebiWAKDtgI0E0kvoXKlAystuQW0FkHeH9CLPz/TMw09yhCyH
	 H/ksYsml+KOoY1HlZsrHSZ+PUQHNjYY9o7CBmy0QFB5oT/AucUQ8llWEjwmjbiwFawD8c
	 dlQAKAIWYLga3NHbOvDYsYbfJuEFfB0XAYwbczXb638Tdxnq7gi7rKbn6sI4d1aiSiwtU
	 VPUBs8J8LHWunSUrs32833RKFOazwswqqqSWHqnZemvVwWnxAddack+YhG6RjvO0nSrie
	 1pD4zQbEd+S2lK4oMEQw/dmVxF0j4DT4CVuawg8I+urz9MiuHxv+x/DljU+tAxjpmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZDlYVebVg223xaBfIla7ipmDKBgjgJbBKxrI6NsTA0=;
	b=CNksM7cM6hQTk48+8hMtjh2BHxQGmvftN4cfaQ1XJtzSKHxcBBRl90sLmLELt5JL0O9X
	 u2gbG98JPy4WWSO9uHX0fwitlKSOXzLF6kzCRizKGpTSrcKxbXA3bQCj4a0M9i3pNrAuJ
	 5nJu5C6nUgIGYqskR31xDLXsWNmnj5ib3eOI9AEVvJZ+KFoaqGfzMkRBmzGyAl8S3IV1N
	 X/KLmA18hye6dAXDiNjA23FUkRMyb1x/kNRSrjA/Y4E6RWrFwb1OuzltW0nayLNsq6pWe
	 ZCOkbX7aNkjbIdkaWVhpOxSVygGYgZLYkSHDjVewMWiSlvCOHFwhzWs8OSv2yY31wkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1GWasDG;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24306606A68D
	for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 17:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24306606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1GWasDG
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-953962ef897so41024885a.2
        for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 09:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787687; x=1798392487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZDlYVebVg223xaBfIla7ipmDKBgjgJbBKxrI6NsTA0=;
        b=Q1GWasDGtjs0UKMkpNJEupMkAWfq/9lg9wSqN95nrLnLUu02q62REI3ID+dsaqg3lC
         ASXYhGN//0K5u531UsBE+jaKOxgnjmgq8MLrdoJT7qxe2CT2wuzhpsGOCFr6EFnuf5xw
         gEXAHBs3+A8Tt066E0ht8GjRjzifmKBZYcw7RP2FeFpxHdIniNmkWzSjzEhL4QBOHPRl
         7f7vdRnO2nMEAu8thgAbnIaSni1atIz6jSOlVFUvFFE8o1DAGxF9rnf3bgFyx41Whti3
         CWdnpF4eg1sZZE9bxMbNormW+ZnPeXmMYDPwIsZWXtFCQt4U02vuyvk6i6W+rsMT0r0N
         fO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787687; x=1798392487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZDlYVebVg223xaBfIla7ipmDKBgjgJbBKxrI6NsTA0=;
        b=GQlbdzWKrpu0oX198HUljurTgnXQ99dw1dc81jc3tRNdHp+F+ljBLpyaKXsGHwNZyU
         M8I4tLv4983ePncjj71Bf26slM1lhHbali86h5VGevAhpzyvQL8lcarEyq/hoAXOb8rB
         L+wwnRAOHtYfZ7QtPHQyVZCaebW6E07pd0vbT6y9uVeTgBdmLewhpZgjopMZS0dW4LcR
         LLYIYlHDgfUsYdgL3uk+a83MjLbeYlNY+koP5a/PlU8kB5H75idv8C/Kuf/F0nBksW8q
         VL19UJhjoKyobMlgaqpHZzxITFOT2v4ipXnh8LBRAc0cfEGWglEjX+zSpZKTmfGuzEos
         91uQ==
X-Forwarded-Encrypted: i=1; AL+hErHDLFvdDpByB2NVOHW4KAZWcVUZoEXPc2Y4dOhLeWsEDNEj6xNvF2df43oSfW0jMVo8ZY6X20hRPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE57l/M/W32j3ZxXdm2FIdnXoXSLsSalNLYvYZu0vPDMNe7PvRv
	8/QB+8NSXRGY/VeL3Fr+0h7zgVSYxQ3QcqCL6F8xU1uzeZrTKnuygrLB8NCJy3/9
X-Gm-Gg: AZFdTZeSUhSViv2NChDD15AyWhdQstyVxOi6hcyJi8Ug7eHUmHOjiivFOBs9bMtARYc
	JqipR4vuyq5Y0tmhzg9yFmlqEH+d7VL6owsJH4YTiGBXUVA0iFRIy0o6wpocazXtncJ0AWT+d9F
	UE1pbx9RxTP80ylB7S7eO5ksmt7eP7MIrx8FSCIXN2uBv5SZDMv6UbtMSws69CB3yR07AGKU0iB
	8/xZLoJwGcD3edxu/ctP6+Qfggkv17X7JyM+Xm6wiQnD+PX4RaeSA5w4eypSj4xjKb6LB26XgBw
	LM1NjOrGobvt+xaGzFGXcT9xzt3xYZAvOCwB/HxcwaU//yUwzCBtJLrrAsxFesqZpqw2jdvtvF/
	24z+aRyuY1TX0ZZNLICKFjP1NvbwuId92oITKJ4iHGnaqrBEGYYjYdTJIjxhz42t78aLmUyTL05
	9zI2eUhB4dDNB13SpCecIQQphgtg50nrCeRKpljpYhUJhNaG1+6LqWShDb9ZypYLWGIekiqDuut
	sC4I3JzOxSjsPCfT0IRFegHw/HwgOBAU3GE1rMP4lfkt/cO2GYXSMOe10GiYMl4F3YVgz9i7y3B
	xmVB0xU0lNFPv7Hk7FIaJTjQgXnNSPJPMYNKFNOsmJIKodiGDNCtNgNX0gmwHxV1bYCb9CBZjMn
	O5faYxq7Na3Z41DKsLOjgNmV++Q==
X-Received: by 2002:a05:622a:606:b0:535:1368:4582 with SMTP id d75a77b69052e-5606a62c977mr89025381cf.46.1797787687193;
        Sun, 20 Dec 2026 09:28:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm44504961cf.21.2026.12.20.09.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:28:06 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] io_uring/kbuf: fix mmap offset collision for large pbuf bgids
Date: Sun, 20 Dec 2026 20:27:59 +0300
Message-ID: <20261220172759.35316-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220172759.35316-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
 <20261220172759.35316-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with
IORING_OFF_MMAP_MASK (0xf8000000).  PBUF_RING offsets are encoded as
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT); the base uses
bit 31 and the type mask covers bits 27..31, so only bits 16..26 remain
for bgid.  For bgid 2048..32767 the mask no longer matches
IORING_OFF_PBUF_RING and mmap() of the just registered ring fails with
-EINVAL; for bgid 32768..34815 bit 15 collides with the base bit, the
decoded id wraps to a lower bgid and mmap() aliases another ring.

Reject IOU_PBUF_RING_MMAP registrations whose bgid exceeds
IORING_OFF_PBUF_MAX_BGID (2047), which also covers 34816..65535 that
previously failed mmap with -EINVAL.  User-backed rings do not use the
kernel-provided mmap offset and keep the full 16-bit bgid range.
Document the 2047 limit in the IOU_PBUF_RING_MMAP UAPI comment.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With this fix bgid 2048, 32767 and 32768 fail
registration with -EINVAL instead of handing out an unrepresentable or
aliasing offset.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..b7503413fc42 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be
+ *			less than 2048 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..2382ad834aaf 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_MAX_BGID)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 6c90cabb1a3a..0d10308bd27f 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -10,6 +10,10 @@
 #define IORING_ZCRX_MMAP_MAX_ID		\
 	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
+/* PBUF_RING base uses bit 31; only bits 16..26 remain for bgid. */
+#define IORING_OFF_PBUF_MAX_BGID	\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_PBUF_SHIFT)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

