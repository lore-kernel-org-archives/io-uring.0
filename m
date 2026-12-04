Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421852;
	b=mbhlKz48kQ8uQMs7IElRDZPxKRlQBzF9IrakxB8ai8j37AKbBXUwF4EMmEIOhCvvHuqr
	 HfbrxZVQumjCl/LjYCv76z3e2djC1E9Ajy3UH0j8qYbQATsJMp613wUexGLl7+2OSriYC
	 sfeN3RV2Cw+n2vki4EtxI7yrJVZx+a0XIs/KY9sg8B77QHxXQqFyujf32FIMigj+YyOS4
	 Ydo9NT1Ta7f8IcdonhBd/b2S+0mcQ3NkIk9gHY79aAlcZ5vmYoxsoNdiHTTPSFrxH75m2
	 qAjsnjSdM7knLhFk+cHEU7X+k/LJwVJyqUPLGJQfPio3arZxpns0vIgEd1mZc+RW3Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
	b=uWQ5P/wtkMQzMV101uKUpfaHhaXR13hjVqq69qFJAs6sSE+VmuLsJq1eyFdLf1NKEPF9
	 5QZFkuAx2oZdjkoS1wVXZQA9FXdOxsukk7HLpvRtBSBhV+rv2VIwBEV8ahxlUAdNT4UmG
	 b68cqumCtPahKO31UBVjhiQ5pKNMkrGZn1p7Ll4PZbqg83cZvY0v5m/I+WYXrDS3IMPw+
	 VUsYBOpcaxQDLGGPAmD+8lYIU0bKfNycr4g5mDZO2OF9LmsEVGdzqzNwTNOQW6R/XZhoV
	 8cl23CvtdaSByMzjtVKNW2QdPje/PIzRZp5M1YXrxyWkL1QkVe3X05R6b839712SroQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhhhZmL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF12606A32F
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 22:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QhhhZmL0
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3735a12.0
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 14:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421850; cv=none;
        d=google.com; s=arc-20260327;
        b=GXOOiqpG59nUpqbU2MOq55dURnpqaFnSGVgQjLLcHb7xf6rKCnaqptyd8YG41hltis
         E5Singt68pFbgDSqV7vtMVFbJl0YUQbr/StcenkVB8rXdgK3rSWflkzdq3OR1i/Qpwcp
         V3qdV8llVGFDBEOCEg4JvKLWco9aP1Hi0hXXgEPTyuvypF12WpBV9KzVPJZoSE0on+w7
         MvZC7XgW2TO8/xv4VkHMY1mYHnz/YEgE2DVZltVgMHbGWQ4XVSNbQprkJu1uCOhEPGVe
         +RfAR0Hjp514g7AIXwozkbNKNX0fS7WJAvtvGvMQlCDIiZe11Jd+XStp/6Iaren6Zm4u
         gC9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        fh=19+qfgb931Uv1yZo1G5/ihCtnNYxwg1Sh0kX2+uARs4=;
        b=CznSfifSJ0VRHHpThx0A153k4kB+GiNA+9AafsV+V2N1B/IBco1hH3cpnMsnUEQ+P+
         MYqsYW6UYQLypU1E3rIHGnljIvKi0qjJekaqVepjo6u9sjEyhuQI4aMy0B2JQ46PttV1
         sjIs2+hwCEI3SQWOGRaNBjWEztYmZ5S+hmONkKYtJ+76Bl/2/SWH5jqkD2Y8I40HfsZ5
         MvH7ocnWnKeLgDxDaoqO08745UIVy4mOTTYhNEkPu7pKvUVdQa0NsEqjiYz4Tk7TP9uB
         q1IXJfek+XvSI7ye3fuiIxtiBU7NT86OpsEfJ8mxeqjq3JIk6Gd4hOT81MM55VwA7+fu
         iW/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796421850; x=1797026650; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        b=QhhhZmL0ERY9UH6eLb3AlHF6YAVD2NMq7KoRQvKt88edCeX0zsr8naGRLH9YDa3Agj
         nJmcF4F/cTeezFYQwL+08vp3dwsNIH6LNVQUDmPaCHwYmXTygHP5I1FlzPJxPWrE0ziM
         ySmwahTs3A1xulTBfjET0k6j71vqoEX+3/mqllXl8nE+669m1y78yCFt9ohyBHwrVwwT
         +P2zC2E8+9dzo6AWgpo5FUMXbbigdor+E+Us9Vfq8vbdNVZpgpc74/SaE3uhXivXfJMH
         ++n5U0GYPb6arVeoFlQlesO4ZKeFyBqWkjSUlgJC0INoRbnUwKX8PRSEqM6E+lw+6QYo
         uDoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421850; x=1797026650;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zqjVZmlmb/zyyapAk3LTzBmzs+Fl49+O7QPGkHX9l+I=;
        b=Dvd0FLj4yZPPsy+flRZzUcDO4yl5wUaD7Jsfc9fIR9qPTGS6rUbmtAKhEVfq/sfiFm
         WaSxk74nSe8LbyfLwP7JNy+nGiBnhbJAeWml1vt8K1ETP0FULlgstuk/eXk0esJm2tas
         mak2a3/MbCkqMfVetxgQ7zZtbNs1kTRGOZPpEPpA68wdiV762FGVckJ6eXFnMd49+xxU
         /7UVGQHfcTaO8GXHODbvEZaB7D4afkRsD1PhATKG82S9OGT7/O5BICxccSLGC3ieRCR4
         T50duPQ9Og7e1YJHBgbnbB6+1LikNuCMNA8sZL0mnGW3xcenEsYdKN1Z8ANGSHgJBWIH
         9oJw==
X-Gm-Message-State: AB4q+uHc/u36uM5QNddBIeOf9QwAazT5hQxkDOtIwLIbq6x7IIemC9C5
	V5//FvfN49po4fqiiVu0Zvvaw0mWCr1RnRXQzgR+gnom+Dq7XrC/ClgOdIHN2yO/0GtjATTn4JO
	GfMb8iETLzC5m278GflH6N4xu0D9FjtRivrKODJG4
X-Gm-Gg: AZFdTZdjPgGv37pKZ3iGC4cYlN+mOIcQlW32D3oCtsLGEbKc1Vc5oLpIr4KiYfHgOcb
	mRsWZzic4ch9zIa5nzgLX+Ynjon+77cHHtcNdzmB+PbOVZ6+P8YVBpctEJMkeEu0lllNof/hKFt
	E9ZQ3NRuGUVHuiM1fd+yacb7WJxry1xdWtSz2WuswWqCWw0nypih49Fkj/goFGbFJFP1xdy0VT5
	qLxHMfvdvzsBmb+CBVjrgbIAaQ4NpzA8NI4F+kcpnKshpbKXKxmDNwqC8vQM0d9cChUd6rcrIkx
	vZ6XqoBKqcFd2dego4dWDat03/cPLRurv5wV0if0CMFqvV+oh1bYU9BTN5c2DdQXaAF+LxvY0Eg
	lwv15ewsniP6Z2lsmJ6yG3KLV0zKkMPlm0jdSIbQ9vuHSTbVw9g79ca5qMhdBNzbv3bE78AsPi/
	65RMsFiiUEh/bxLJfx8QNatCyjye9G5iHInZwjS+Xzc+6j4bKI
X-Received: by 2002:a05:6402:51d2:b0:6bc:c225:746a with SMTP id
 4fb4d7f45d1cf-6bce096ab47mr3070a12.17.1796421849535; Fri, 04 Dec 2026
 14:04:09 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
In-Reply-To: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 14:03:58 -0800
X-Gm-Features: Aa3M54qf5ljnmOdk5j0IRsxwTW5yzB-Pg5xnSgjdBtSLAD-5PZX2wlI-0l-mS30
Message-ID: <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, axboe@kernel.dk, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
> dma-bufs follow different synchronisation rules comparing to normal
> memory, the user accessing it must use proper API like
> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
> dma_sync_*() family of helpers.
>
> Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
> ---
>  io_uring/zcrx.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index 21e042b3ccb9..ed5e81434bd9 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
>       unsigned i, niov_size;
>       dma_addr_t dma_addr;
>
> -     if (!dma_dev_need_sync(dev))
> +     if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
>               return;

Nit: checking `!pp->dma_sync` here instead of `!zcrx->kern_readable`
would tie this directly to the page_pool flag set in io_pp_zc_init()
(and pp->dma_sync is already in the same cacheline as pp->p.dev). Either
way works today since io_zcrx_append_area() enforces all areas on an ifq
match kern_readable, so fine as-is too.

>       niov_size = 1U << zcrx->niov_shift;
>
> @@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
>       if (pp->p.dma_dir != DMA_FROM_DEVICE)
>               return -EOPNOTSUPP;
>
> +     if (!ifq->kern_readable) {
> +             pp->dma_sync_for_cpu = false;
> +             pp->dma_sync = false;
> +     }

Matches mp_dmabuf_devmem_init() and looks good to me.

Reviewed-by: Mina Almasry <almasrymina@google.com>
