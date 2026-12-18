Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619759;
	b=Oy6TQaF7aWsTxjNItzR7Q66dr7cmiK4nxHvIoKoBKaDMQWw0B0Kva2hX156glz2x9f4f
	 TUDK7GU0OTqvmCHVGftkcRAso9oCO3X5IMKSzJ9Gv5x5qQ4VWr8hJtaILCINp2xKP9uN2
	 fVBp7xpGPjrjpje9JygZ4+oHxPdmJl5Ekrex2nMxv1X3N1uCbY+Pw0+obgrRYAo+ASfKa
	 ldDN7OcZmhaWkoQVkzhM2rL9yHVrTx0ijo4iT8RDMXevCqTV+wmuUoi+iXInPEO1StjDm
	 GvP19leAojQ3+NLuGdQMjhz7dA/eql2zkeoQnx8x/tXzGWbdC/mMPyU+Q6cWPmuEiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
	b=RaMDQk1Fy90fOEqWiKQt7DAVBSf+gTDrfzpLYAbWPe2r7c8puZus9omECGki4e6CHXOG
	 4YXq85oeOpQkSFy/u6odWdyC+AYhC4ie5fk81y5X1toZD1XTBGWeYkWyuKDaCiZPEicBd
	 O/QRJXDyz9fMI2tITx/6iAYa5cU2gEVE2rTSW93dH0ruTv4TKqKpIJ7K09xcPWnf8uqiu
	 snCgicxWwvsJMyq+wFRe2Xm0RpaIozkEXpBnRHpO9EQYoIOCTO70fsto9rD53Tg/FzCZU
	 33LCr3xrlRcs+ZRpWrfLVHmGwmoNbzEVzhr6jmOq3aReJvbk4Ug/83RRe8YefJhkNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CBC606A691
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 18:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CBC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8654b652497so1417393a34.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 10:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797619752; x=1798224552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=UgDdKL0FFn3duJPKryNteIKBfvTS6e+zMIrm1uj3jmSmwywhT5MN0coMqlDl9IXOlQ
         LOXuhO4G/QAI29WQwFuHZwHx6aEBw46FuxnKp8u5mUC9rcsoO+CQRMXNSLCq7HJ1qFXh
         sa9dnCwFbG9NewR9pjuatlLT7Ho2X3jeHTXBvwvQDSDM2x701YgQuy3alPYkPOvdpbLT
         gu8MY7FS7KeUFTvyGwRD6EiO9MA0SqCWisvsqMDTem/Re9s0jcZybJQGjBgVTrlobm9s
         NUKf5zESJDXOWgApD1c88VsC05egOQ6B2Z2mpC6sJvHO/zn7qmHJSsk0891XZ6Mr0A1W
         lI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619752; x=1798224552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=DYuKiGnSTm0yrxNsBq0WElEtubUx1ZUP2ulCIns6vuIkbdtyg6OctbqpDh+7CO2qgH
         MFVl2SGNAsoXtPAGgiaTwmNS3FrtCJ/9a7C6hqk/QJTOUDrXMHkpKBoTkqomsVjqiJvH
         oDlxen9k1KdboJ50x/2ts6CRQ5iE2LXeSVTX//9vJaF6lajVVCqCl0iRoturFMty45mC
         F5TRZYw2DiLyCXEp4mVcTk3s7UZeNpg0ogf187fgfsrvwnr60uNn1s1c7TNSqajTzq+Z
         ea/obrzM/a7tJa+H0I4NIHQgKjvxjUgsksh4qRcjzOHd5n96JvNruKCPfDuiJZqk0w86
         v/+g==
X-Gm-Message-State: AB4q+uFPO5iKLl2g8r6c1uFSX723VUkjg+7ixATserkI+k4fq5iO99PQ
	L2XRUgbONMHZEK5Tw+dUukem14jd4lYtzWFx5SESPIHgIb8ku/eeDyBWWfZr+pBvI2Y=
X-Gm-Gg: AZFdTZds80a4j4IxrEsoQagV5b+Krpmf8/b3J1v0VaCFZRyoxPJCEqza03nHDmIbK45
	i8xdFZFiJ+INvBy1CqHUy3GUbikK/pzFMiR10ZyQ1Y2vPmez61ZCjXn8utPfRQtvctfsIJ2CigQ
	gYG0mvh2UQs8uTZmuhX8PQwTMREG3IyZekqgxWqiXfthCEvcWktoqyDYTMiMDwCiOpRynIe3blB
	pj9gdygxSEnCCEa7trrQNjoF0wxnecyMa9L+9UFb9P4eE5ZGutRfd2pQZ43qt8de7QDQqHlcjor
	Vhpf7zqRKys0xakN5Z8XOgd4c+uaj8ciKVd7i4Ug5lW2SAXxDZ9lDAByRhADYHetYjHpFqUKktN
	pFML80/K6kj4I8rbNC8nhbgC6qMVYGsN+1wtFyG5Bq+AbUKd/pZudY2/LzGePWyAFI1VJZKJlpz
	emDTj/DOCq+765YpBO+bei0l2ry2lNAQtu2EJT6I8Ic2SUJGPqkZWxUd4reTUtGmQum5gkmJBzB
	g+PkcTMdiLqtJa7xwvLciJSz4mMgpH+2/Od46zcQsGKuba/ZEyS9XKPIQBuiJTTpfp47HQktm1b
	rOe42Ah2tRGdlhTMYiQjKhw2xergvMg6ZxotvkyzYuqfcWyPNxQntyExiTjUUHEG3fOuUeq2DjZ
	YoU4BmkTSSHp/TLrk0CapcZ/JUpaUjlfGuMeDyy0WUL4rj96lW9CuC2lDYTKGvJaHFw4G
X-Received: by 2002:a05:6830:a1cc:10b0:862:af88:e9bc with SMTP id 46e09a7af769-8663ebd422fmr1620300a34.7.1797619752537;
        Fri, 18 Dec 2026 10:49:12 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a3932sm12013481a34.15.2026.12.18.10.49.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 10:49:11 -0800 (PST)
Message-ID: <2a3d026e-6c64-4195-a746-119306107040@kernel.dk>
Date: Fri, 18 Dec 2026 11:49:11 -0700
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
Subject: Re: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx
 and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 11:10 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset encoding and decoding for large zcrx ifq
> IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
> overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
> offset returned by the kernel fails with -EINVAL (and some larger IDs
> decode as another region type), while for pbuf some bgids fail mmap()
> and others alias a lower ring.
> 
> Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
> the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
> kernel-allocated refill regions on native 32-bit kernels, IDs are capped
> to the legacy range because the mmap_offset handoff is unsigned long on
> 32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
> largest ID whose encoded byte offset fits a 32-bit page offset in
> mmap2(); user regions and imports keep the full ID range.  Patch 2
> depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
> bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.
> 
> Compatibility:
> - zcrx IDs 0..2047 keep their existing mmap offsets.
> - pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
>   ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
>   -EINVAL instead of aliasing, while userspace-backed rings are not
>   restricted.
> - On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
>   at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
>   Registration beyond those limits fails cleanly instead of handing out
>   a truncated offset.  User regions and imports keep the full ID range.
> 
> Tested on x86-64 under KASAN on the final series build with raw io_uring
> probes; native 32-bit and compat ID caps were not runtime-tested and
> follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
> page-offset bound:
> - zcrx IDs 2048/2049 failed mmap() before the fix and map at
>   0x130000000/0x130010000 after it.
> - pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
>   before the fix; after it 2048/32767 map and bgid 32768 registration is
>   rejected.
> 
> The series applies cleanly on the stated base and checkpatch --strict is
> clean on both patches.

This to me seems like some LLM finding, because who on earth has > 2048
queues? IOW, why not just do something ala the below rather than try and
"architect" around it?


diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..afa3dd8f8e68 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* the id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 6b83a0c5e1a8..f539a0d1af70 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1041,8 +1041,14 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 	ifq->rq.nr_entries = reg.rq_entries;
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
+		struct xa_limit limit = xa_limit_31b;
+
+		/* the id of a kernel allocated region must fit the mmap offset */
+		if (!(rd.flags & IORING_MEM_REGION_TYPE_USER))
+			limit.max = IORING_ZCRX_MMAP_MAX_ID;
+
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, limit, GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}

-- 
Jens Axboe
