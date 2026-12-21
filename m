Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890664;
	b=D/5kBo9PnqEpLoVMoovpMJ3r3bRDSFfjAidyCvleLIqOFsBxY5uBQYw6AAy/NTFuUOVG
	 fZOaGHwDAwCJ4nkKi6RiEkcggIWN0uvljdWg1oySBDbB186jLUZdIUXSoRbmZUHFi75KX
	 +JdbzWe0XbMzo1L3OXIOIprIrnltS4kEJHGeRtMvRkgsAQn1Xm1NF4LCAHxsW4NJbBq7u
	 cyE2eLK2bOF9mVKUw3HVNvuEhIX1TcSYzfiJZsTo2JmoCW5y6A+HZJt5GVGrOIKRrq93z
	 LY1gUpoT2GBJT2VUCA6/H7m14DvPv8GIxrGxsNYouLkI7hCqMVA9MXokFtoWsM+v7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
	b=GMWuSbhn7qo2PlDqdxbXw8LqxZ0x0n6+ju2Oc3oWETi44qZMpSzpLhH7biCac/CPwuaD
	 SrEWrAV8dKXi19HmacyFXypMFd073+NQiOAHfZGsC4FE79eYee3S95AiJDtQomYUf/2VI
	 IhfXM1oMAmEpXxN0s+fVO5NF4ZYD6RDvMvo+KyYE5APmqT4ERCY0yG9muTwA6VVqfidw2
	 gkJqCjla/BZyC2CmS+b8vg0ATa+ABglKRCAxOQQc6X0Pstyh3pYCH9dx17mS6GAW5/tSX
	 KGsQ9XR0NALXyJzPw2fRcAzjDqJXZ83+SHKqhhabzS48eZcH46Nc7+2P6sJ33OgKgaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84CE606A333
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 22:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84CE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1255955e9.3
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 14:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890662; x=1798495462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=Kp0URLjpth8bso0mepDHmXlXQ3IbkyXuVsdjStfm9e3cQJnKGTMnVrfxZi/WIbvKi7
         jPSkEmESFDH193gyzw1h9blqDxKqvdqpyw7daT2mAg1QAbh7cMR8pvpqCRalg6UAslmn
         LwMb9wnhxKwqxf8oycvbibGC3lthaicQ9N/F9WwVf0ApccuarCrCD0FPcagBD8LK8zBl
         EQ14Ih8g2WI/EL6IouFmNI0jKHDyGizJkujM+HEhxtnZrz174EmKxNi2GPw9KZCtNEMw
         zzd90iVhcExt+TFINMVPq9cjvsZMHNoppFAjWtrqyl3JYZL0CA0fZaEWGjtmfcR2EwuX
         qclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890662; x=1798495462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=dnrDnpug54PYePC8BFSUXj1s2Mrjdn9kx4lL5dRxefquPiCEeIZnxgnzyJeO1QRhiI
         2C4IDUxPiXomERkaqZ4HkQWV6ByBW2dmxqow7quBHEDKgIOPWhvz9PvdrqgJQ8GlnD9H
         4JjDjrN4BeuBTtFqVQHzHVGwrLBWHBK+IQM+jUJYfAIy/GD+blybXoEEA+NQnl4jNhhL
         MCgVXUuoferVqPgLnkNzmUgTYt7KgHknA0oEVVP3ldhreqQAtbG0D2gQwFRgJLa2LjJ5
         NfjYo4GvAOYu3B6JNQWYmyQyzX7yvkdvAOnvND2CQc0d4bHo9fQdI0G0Rb5Nb6eZC4wq
         HSew==
X-Forwarded-Encrypted: i=1; AL+hErGrxbETL6EnzHQ9+b7Mm7eAx7dL3wBxWTsglbJj9cMVVuR5ZnHj113uJNmFv/iWBeXyeQz1RgHn2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFK0UO+OS2CCZTJjPag0kQjIwt24wTIos5nz5uwjfNPxePjQ1nq
	xQOmgVd4PFh8+vaOqQz3VWTQ0C5dtntXoa1SGAq7Hnm93fqtyTz9WGEaFPPoSg==
X-Gm-Gg: AZFdTZcWNvqC6KJKbl18iqdLzMomwwlnRsfe+Aika5QSJcqsbnid3P8xwzqA2V5uNcI
	wgGHKCTOL7Ftd/qrS6l66iRJbg7ezi9FgbtxfXTKnyVA6R6h493xjb8hkdaGAQsSnFypZP8zhX/
	EENFktOSRQhCBQbIhRNGJ4dLjxFp0HjOzCgrPE0/Y77V3zgqJfRxCl5yqNvp22m1U2hiOKDQZmx
	9x8p9N6RDzcMzHu34sSPzlOgMtzHX5Zv9hMF/prXz+AiIrgSphZb3RETTKHPWpsuPiJ8Fa/fYlv
	DizOuGXireSdV/LbvncLgrcRCPT6aIJ/bZJghAGwJybZh8dNbY/uGiMj4deKzPW+KuXrckgNvZ6
	gjpdi7uOeLVJ2yTNbRikcOF3i9w+G4SSRnzgs+Oi3MrHuIt/Ao238A8+Q9o07/lwNsRxUTkjIQI
	jqV9heyPo0o4cDcP3RmSDCqG8HlhXS6U4mGtYNlCTtZLBIHVTYazth2Y9zC9sW4E0HXc+skMn6x
	qEqIjkGkUleq27JF2CwKYkv5AGPW96RhPLtffqR58ehGtnhjb5OcX6Hf6OIBzVCAaGY/3RCDAf7
	+XGLCZo8XikxYBMA8r/ShwS4FMjG3/rZK3zTraE8W3kMjmRLl+iF6yWhnaC4TXQYVb5AlIGz/NU
	GdaL67dJ1Vrj0U43Z3i08nhaeRGL9rL9znpQl6C/wgbOF1glG7ykCnZWzX/PBy1L4DLLgNm644d
	Yyn1ZAdgCc3zVTZOnC0u4bT8uD
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr2272675e9.14.1797890661826;
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm251536695e9.12.2026.12.21.14.04.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Message-ID: <8d905487-3c5b-48f6-af7c-f29695f35011@gmail.com>
Date: Mon, 21 Dec 2026 22:04:18 +0000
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
Subject: Re: [PATCH v2 1/2] io_uring/zcrx: fix mmap offset collision for large
 ifq ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
 <20261220172759.35316-1-ndokutovich@gmail.com>
 <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 17:27, Nikolai Dokutovich wrote:
> io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
> (0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
> 11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
> mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
> another region type (for example id 0x5000 yields offset 0x80000000,
> classified as IORING_OFF_PBUF_RING).
> 
> Only kernel-allocated refill regions need a usable mmap offset;
> IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
> rejected by io_region_validate_mmap() anyway.  Limit the xa_alloc() range
> to IORING_ZCRX_MMAP_MAX_ID, the largest id whose encoded offset fits
> below IORING_OFF_MMAP_MASK, for kernel-allocated regions and for imported
> kernel-backed regions (io_region_is_user_provided()), and keep the full
> 31-bit range for user-backed regions.
> 
> Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
> ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
> 0x38000000 and id 2049 returns 0x38010000, both failing mmap with
> -EINVAL.  With this fix kernel-allocated ids stop at 2047, so the
> allocator fails cleanly instead of handing out an unmappable id.
> 
> Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>   io_uring/memmap.c |  5 +++++
>   io_uring/memmap.h |  4 ++++
>   io_uring/zcrx.c   | 15 +++++++++++++--
>   3 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/memmap.c b/io_uring/memmap.c
> index 8d88fc7221af..bee95ae8d401 100644
> --- a/io_uring/memmap.c
> +++ b/io_uring/memmap.c
> @@ -299,6 +299,11 @@ static void *io_region_validate_mmap(struct io_ring_ctx *ctx,
>   	return io_region_get_ptr(mr);
>   }
>   
> +bool io_region_is_user_provided(const struct io_mapped_region *mr)
> +{
> +	return mr->flags & IO_REGION_F_USER_PROVIDED;
> +}
> +
>   static void *io_uring_validate_mmap_request(struct file *file, loff_t pgoff)
>   {
>   	struct io_ring_ctx *ctx = file->private_data;
> diff --git a/io_uring/memmap.h b/io_uring/memmap.h
> index 0714bb5a9616..6c90cabb1a3a 100644
> --- a/io_uring/memmap.h
> +++ b/io_uring/memmap.h
> @@ -6,6 +6,9 @@
>   #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
>   
>   #define IORING_OFF_ZCRX_SHIFT		16
> +/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
> +#define IORING_ZCRX_MMAP_MAX_ID		\
> +	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
>   
>   struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
>   
> @@ -18,6 +21,7 @@ unsigned long io_uring_get_unmapped_area(struct file *file, unsigned long addr,
>   int io_uring_mmap(struct file *file, struct vm_area_struct *vma);
>   
>   void io_free_region(struct user_struct *user, struct io_mapped_region *mr);
> +bool io_region_is_user_provided(const struct io_mapped_region *mr);
>   int io_create_region(struct user_struct *user, struct io_mapped_region *mr,
>   		     struct io_uring_region_desc *reg,
>   		     unsigned long mmap_offset);
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index ed5e81434bd9..218814bc4c6f 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -863,7 +863,12 @@ static int import_zcrx(struct io_ring_ctx *ctx,
>   	refcount_inc(&ifq->user_refs);
>   
>   	scoped_guard(mutex, &ctx->mmap_lock) {
> -		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
> +		struct xa_limit limit = xa_limit_31b;
> +
> +		if (!io_region_is_user_provided(&ifq->rq_region))
> +			limit.max = IORING_ZCRX_MMAP_MAX_ID;

I'd just unconditionally limit them, otherwise looks good to me. We can also
freely move the value of IORING_MAP_OFF_ZCRX_REGION around in the space if that
helps, but would need to take a look if there is a better spot.

-- 
Pavel Begunkov

