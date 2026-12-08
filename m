Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754297;
	b=XTZHZOJjsDFwD+++BdnvDBBonls1ZXsPq2A7AkZ4NG2qYvLU7YVxVfyX/MhGCZIRuuzD
	 MMqbG/uV7YHvXIKeVf0WmpZkaGoOqC3CfjPsDjMjnCHxqBEw9aWVttfDpMeMHuV4Vhx80
	 7wUoL6dDU/tYNpZk9MB8CJTfP7APJq9ETOkl958G3Um9zAS0Yv3JbYx834u/zVN7IFE97
	 vzLjERVuxoQN7DWHF/1kxvVy8/Lxc4VEk00yRq3Fp6LC1BnpjUTIVnO15KXLHGFEzFuoD
	 Wrgm8lGUTKRDIqxU709JoNbv9Fln9TQpz9ws3v/4oJvPJ+iXTplhjNfcvlK0CH+wCbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
	b=QAaUBv5Q7vxpr3RmV371oR/TARj+eAr0dveiFJYhLeBHKBq/iYDTUd9AktEpMrTCVDUV
	 OG3oAvmRtlDhfcBoUmxy9bKykLpN0clqjCKnmJX9DKPuzN/0z+RyqWGFd0QddlJGONQfd
	 tONFfsXZ2bHRGHzrUSLAR4h/rA1OIXiRktdAJZzy6oO6pUbXEidAMDLzjdOBeoDiI9FyE
	 1zTXFcWrZ4KNmgQns83S2GlpgOErVAFpS2m+0UE9ATzH9f3kB53AGguoEqrGXjE35myWl
	 xaSegmrBvO9snv4lYR6EuvSZ4Xh3BxVQeXHHTzuO14e4dFfSJ7gOp6qDIKQyD125aPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442F1606A338
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 18:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442F1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so589a12.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 10:24:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754296; cv=none;
        d=google.com; s=arc-20260327;
        b=M+7pHS293ZzjdPmy9Qc9H51nzx2gseYne53W0xW2+kyOUoclIKOe27mXT1eB8XRvpy
         xmQdb1sBi4191uEQfeZV9EKHx23PrCwZUqFWrHj7B0Y4MF83TldtYrm1lZOfRkMnhMiM
         YKAMQWT67rTCIyQ1LU3iBWxoRMmdA0hlpLDTlRGk6Sh+7mm4YjxAoiExhFgraGIzdEYH
         b2aFg0DAjlrBgHJ+SujobnWWP6CXCliCpPeDZXb6sDgk46yr/y3RIlveJEMViEl+y5UI
         ZyT9IoY7mpvuWjCbEyxYPj4UKMF8X9UYYHdJg+WIudm2GuE3HP9RBvr3WxQ8IAtyNILT
         ggcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        fh=YlWsYpHyThVihlGrfcwlLrCEP/vtyQJIWfAoVWs+PEM=;
        b=OIPsPoa4HhQFduLwra+cDeN+yB0lgukQria9xJGYc+WLeuMpFSpiCZ+EHv2sorp5K6
         owoDzNKFBwlEwDnZHHh0/pKRY1HYzQP9MiVKO1ZmOsVw5+ws7KXjnJZLktDdBVItYipv
         eK/5zJGBuvXMvGJt4PX50BkzDjUYnN7v10zdOynpIPrIXHtJenLl/0+KI9yafLsEv/tr
         nIVd5DDtqYMWH9db4m6zUzg47hogIqy60dytr6ICsdJZX9699UwpesXDVei5fxwu9Mni
         hb7CHlzRQWZIuyeHunzk42LEsJOP//l5/wD+OOhZdy5ECGMImWSGcFqNnFTtviXlfTDt
         hw+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796754296; x=1797359096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=DsPM514QdZhR+/ateWit3fY4YDj9IgN9H14jI/vQ5Mk/GD3EyTEIQHcrFtDpRrfLIE
         kZjKqFGKySqsm5hS/QWQW3Z5pbqS7u61XW9Iy0ozP2MHuTtY5PUUKWewQTVBCLHjA4CI
         dLCSY4TkCVbS2Bqjv7FhYKnJwTWC3z4uMBPg4M11AXFRD1qmaEsyM2Qb7q6fHEyNasLl
         XTReI7T8fJz4cTxIlQL8eZQnWqgzTWoTqSQJ47T59+XtctaoO/4BYxfM+SEUikCLdTMU
         BNKzz+lDApHKZRbA8eSEy4+22E4s8iBscSjr0hZXBYNofRz086uyUBSiUJn+kaEirKMo
         SZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754296; x=1797359096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=e77YaqesC6UyNcmNIXqi/v6f60Ay2H2DhIknb+bSJVp2JCzL9e3cZJDMT+ajFjETbd
         G5IJGQkLJR+lweaKwup6AhAzqrkpwg/FG+g2xzpEnEcKxIYPK6jdRBmSfyX1vQo9bU5w
         J8sAW2jsSj9Sr953J7XXEWU0fKMKpBg/pXh1lnQqRcUYE7/DzX2Q2NYc2wXGshdJ/qIs
         CMBX11BsIUulVNOWM8pnyYxVrNQWQR57lTEoKuh8RcSZgiRbjN2dwWkB++9Utt98eQj4
         ckAY8Y9JZ9KwEfK7xCawDDKuUFbAgDn6psXAPWYL8bZUrnBlIvvpdHgl7wtiEmmxe7hg
         CdFw==
X-Forwarded-Encrypted: i=1; AL+hErFa1D04EhfHFa1wJcO/pBgiTpD+ucfxPrOQCpRMjogc1jNbZ4kVSrwlV5l2S9e0gkU/cwcz+tbl6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6PinTLdpljD3uTSsSb43/4P9iyEQ2okkPoQFv94NfywvUUF9S
	flXMiAnGVSbWTD6bc9IKtR8DL9okrxehwWfc9Eu6iUmHdlWXFAvN+iHH2R6JMTrHSoyMdieYDg2
	/gC7OTBCDGcGRI+TalYBPqbvgEOH7bGgKk9YjarT+
X-Gm-Gg: AZFdTZcLhoLCXqG70rg3yv5yujohgqt6ez25uj3W2bxqoeTPXOV2FAYlxDXrS24sfOW
	QdDiV9REEdBL2zYTORgQ8rvaGuV4ZYvmq94496YCrlJ834n6LNFWoud6VxJS4Ac9ESHTaf++Ka7
	ExCD+xkHY0m4aTosYJ5T5Rqf6LA3pvMUq6XDLDa6LDxC0JyoHi0PofDQtMqeETQ6SE6LTqSQrhi
	Vu7C9VE6zLaj4JY+3Q1uEJRIg81MjKHQw3SeLEc6JQ+7cBUKp2VU9kVGs+pxlOExR3RnX/+fhLe
	9iiA2f0Vo4VzeKrUOgrmt/yVMhLZurxIY79ZMU5aA0lsRXFk+9SkSg2+bY0ywpUDw5lPvUjRZJ1
	MEOWwyhNMa8K3RhoEQoQcbK1pvUJ5JerNpwJhi2/p5UOb5LuXM3cEYbKzQGCe/sQygkufXho7Sq
	DtvEJBe2eV+cNRr8EWuIQkuv6bNtII6OETizreWA==
X-Received: by 2002:a05:6402:4f:b0:6bc:c262:57d7 with SMTP id
 4fb4d7f45d1cf-6bd6e13a8ebmr57469a12.29.1796754295212; Tue, 08 Dec 2026
 10:24:55 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-6-almasrymina@google.com> <179651566429.3148.3695287259978976134@kernel.org>
In-Reply-To: <179651566429.3148.3695287259978976134@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Tue, 8 Dec 2026 10:24:43 -0800
X-Gm-Features: Aa3M54pQX50uC3lTlu3rjGn1NAfsr8uFQ77NMx1sRrD-yDOkhEhJTdyWXTGCmS4
Message-ID: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com, 
	bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net, 
	dw@davidwei.uk, asml.silence@gmail.com, axboe@kernel.dk, bestswngs@gmail.com, 
	io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:07=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
> > diff --git a/include/net/page_pool/memory_provider.h b/include/net/page=
_pool/memory_provider.h
> > index bceb5f7740e2f..82eac3feefc94 100644
> > --- a/include/net/page_pool/memory_provider.h
> > +++ b/include/net/page_pool/memory_provider.h
> > @@ -26,7 +26,12 @@ struct memory_provider_ops {
> >       void (*destroy)(struct page_pool *pool);
> >       int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
> >                      struct netdev_rx_queue *rxq);
> > -     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> > +     /* Called under netdev_lock(rxq->dev) on device unregister or que=
ue
> > +      * unlease. If @busy is true, closing @rxq failed and hardware ma=
y
> > +      * still be using the page pool.
> > +      */
> > +     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> > +                       bool busy);
> >  };
> >
> >  bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr);
> > diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> > index 20597bfa146d6..ed44835a783b5 100644
> > --- a/io_uring/zcrx.c
> > +++ b/io_uring/zcrx.c
> > @@ -1457,7 +1457,8 @@ static int io_pp_nl_fill(void *mp_priv, struct sk=
_buff *rsp,
> >       return 0;
> >  }
> >
> > -static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
)
> > +static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
,
> > +                         bool busy)
> >  {
> >       struct io_zcrx_ifq *ifq =3D mp_priv;
> >
>
> [Severity: High]
> The new comment above says that when busy is true, hardware may still be
> using the page pool. io_pp_uninstall() never reads busy, though, and
> still unmaps every time:
>

This is pre-existing in io_uring/zcrx, not introduced or changed by this
series.

Before this series, netif_rxq_cleanup_unlease() already ignored the
return value of __netif_mp_close_rxq() and unconditionally called
__netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
io_zcrx_unmap_areas() and io_zcrx_drop_netdev().

Fixing this properly for both io_pp_uninstall() and io_close_queue()
needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so
it should be handled in a separate net patch rather than bundled into
this net-next devmem lease series.

--=20
Thanks,
Mina
