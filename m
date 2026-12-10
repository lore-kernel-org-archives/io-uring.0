Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938396;
	b=vT9kzZU/fPRvmlysZIrv1/XHGjzH32ap1pqsSQ3gkxJWMhpUqfizbSQxDS8s88ikcKQ7
	 SWkk2ZYwB1ceJeyrWsU6gLbG91KdbNFupXR+gb/sNRZPDzOiTTmcceHTdVLp5f2BoaDZv
	 j88SaYQ9n9tQWSDgDWWUO7xYI2XuRD5ewT79jpkjer6K0k28c3hiOtw3Plg3VL5ynFTub
	 ExPjdQr2dVKOxaSxjKNNM/D8gLseUsc7GW26f8WBDiYowhdILDMwaGtvG/Q9YwFPsgXv8
	 foisUUGjeGNOXPutVKPKGVLGdJO2D1IkOUac8Cg88bm2yacM6L4Fv9ARusMq2KE5iHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
	b=HWV4ekmkxLM29ZaPp01zuilPgI+HqAzzYcz9cv6h03h00b704SxesvTHjuWMsckEId6y
	 22bFNuCfI6Xy29FnuZmkuPczWt+bf9jamY6WUE0cIqkvNzmZ/nn7aQbqkIOKMh6vXiBqa
	 tT2njPZHinSInUxuMbXhqQ5GqOF9ik/8bBuH4qNTxz6zl6Z2TTUGnwhpIgbMMT55xEDBU
	 YTgSdvnShEsRGdZiL7KtR4uMc2sza90yfNJM2G2Lwjqm0Zeh7kTpUg3ulAXsoRHchdm14
	 Wqtx3q1m2DZE+xFU0jeNXnPP2JGDcdZoc8JsWSGr/5Eb/wK6t6huyBsRW1IezLoeM9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="faECLY/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9A1606A325
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faECLY/5
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3866a12.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938394; cv=none;
        d=google.com; s=arc-20260327;
        b=NGvHExY5Ecrzs5Bqc74Hq3YaZoR4iploHimrEeTlb+nUIVY6jBeaaKih3DxD6itw3i
         Iuf8purWtAo5pprH+7wbIC2nVsxxHeE+w4ZytDvaoukoLSAGaW5XGRMNSl6l8XQ2mcFy
         liIiWMnRrvbQuRrXdB0ez58DLtAfw2a3sPN2QiyBGgXQNahXM/a7MWIM8j5JbP+46uJg
         6mTw1mPhHrycP09f13ofXwddBxtE1cajrb0IKLPQRAaHGPFWz2cqDoTvubFCmuH14Wk7
         IJjtekRK6HCMrSb94FHHNrH/cT7vQq6dZrRXfbMNMGKxFqiTAwW9sIASZQQj5fOCwIT0
         /c2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        fh=CMlglHh2Zuj2fGRQWidr100dSWccUsN64M+I65G1LUE=;
        b=mmf7MOXIdgvZewthfqH61AHxwvMHySCu4chRVQ1xktEwfZFALwJ+DISxw40Us5qXM5
         v2GffThKaLKdpHGEvvz+bN0yQ5qK3LR/JoNs1hDfY9bUmZtavqzTXACUfrrXWUw7uLqY
         LEOQDqOKkFiUEhCG9/F6fqiyQW/imbI8HW4+4HaN/Sxn4MJ3o0rvKaspiDNjHWS55GQC
         clhuPRses5jX06C7i50nhSFTO41YyFyyEyIhxMi79yQimjTklUmvWPK+9p/BB3Q8Fs8K
         2wqvd54Zmg/3uDJ64HBqnwEfpoht/OjRvMW3R29pOIa9ipshNDcAZTc4bsfC9Tzwkjfk
         D9+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938394; x=1797543194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=faECLY/58yoWa3x+5j10HsfCqDk6QTm3FYb0OpytdCz5z2wfVap/tx1mYrnCemYKlA
         O6YQGKBWOYs9m6vXiMkZcYQgRbFBBkSyb+rajEGf40U7DBBNJj3AgI9cw7TaTipF9oUq
         rBiq1NGScqvs/3QcBh7rSpU69RB6NNRvvebgwFaJUQueK4XBWMycVau7MESpPGbeVHTp
         642HCLJH+tZn8wGaG/cG7++xBXYVkKxFZkIxyExf/np5LsXN3ANCSEfsKOENH9jit2tJ
         +yfY4W5Iw8dWOv2fso3BNOeaRzPUy3IxeTbh4qoDNsK4G+b2j/I/llm3nZ1LiJXr21Ud
         pjTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938394; x=1797543194;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=RD1pgYpjZTDFHtB8rfOMRlq+kGvf6NNxKtTeOm/lgMi853JXZRYo2ml2da+6OsFS1u
         S2Kqi1zcK0evo4zJlR83zUimFh4gNkjV9zfLf16tTbwKR05uob4Q7Ix/9J1ZIpl6Otyh
         qnYgr6NgJIWa1pdxeGF1lU5AwM+0eR1+Nqb7dq1ChKEaHmEkDXmqF/uho6tp7VJLuw6i
         OcfirJ1lwKQX6esTpJtMSvfpGtX8TDqX3AF309NngU+TuBtsRYYR2+oiBHEQdKzjz4Z6
         MaHf2qe3yJQWyTVYuUOHPXEo4GGuv9XOsuH6yww/ku3yv5HhAnU6RSnhJABpKv19lPAJ
         ukRg==
X-Forwarded-Encrypted: i=1; AL+hErFUgubeJkHZaj+1doZ4qRZYlckGhPjh08xyVSXsP+yE7OMFNabkDl34BGd+INwwH/ZUOIA+Eba5xQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG//EWXyi0TVNhxavaiul7Swe5RiZGBW6OTCiPiAAA6htzHTO+K
	3pkY0qyrKyUZQYreTpHK2Xy3woBRwE0HniR0nW6BZ+nkP81iDyqpFWHgmiZzh/6jWrOMEyeEAut
	mbya+MXKt5g/ctnFSYQvFo2Vq6nDJT119B4cneIBd
X-Gm-Gg: AZFdTZfuHZ0UsZo1HCM/+ysrem+XDCL4B26ijLEfSiNyOnfWWmiE+AXvU724h4I/qYJ
	hvHnlMg6HlleecHyq78jAjvjjeY96o4XMge8J+ex1yLhv8f5rw1fF4+L7j+LDt78E4smhih8z8g
	2UfCLRZVbIQNo+hS83MIg/lm9u7f8arOTQ4f0LEfciaZy4r1DbGDy4ah9BCUakCGEBoQYsIcZ04
	b/x51BSCJGwBeqavS/bIAA6e5AfNxZI6yvOHEX7tL+OX6Kdg2rk7RJfZCb0ZgiKjmTcT2n5Kayc
	KkvLIEBB27UFwvU7AvabyN3uHlSZbqYVsgAebu7bW14vdAjNtzvc8+xB8ld71W6JeP7hJaYH9WZ
	c35hoQdWjnZxOLE4WCswxe1osulnz/JBE3VszUyKwpch6lJohfq0Em32QKUwsVh/jJQqHFmnFsS
	buXIFVrI/tlZxfwfZUgdNE3UEzeCENhXtgw1R8JYnI+XmfWXjwc8gfIjoARi61po8y2rrksw==
X-Received: by 2002:aa7:d64a:0:b0:6bb:d5a2:730 with SMTP id
 4fb4d7f45d1cf-6c1a3858df1mr3552a12.8.1796938393724; Thu, 10 Dec 2026 13:33:13
 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-6-almasrymina@google.com> <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
In-Reply-To: <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:33:02 -0800
X-Gm-Features: Aa3M54rnhy591UZHpAn-DImC1uXE5qljWsYT1FIgifNw65GimGx8nuMWpat_quc
Message-ID: <CAHS8izP-1t5aB+5Ztbph3=igU6PoZ3r9yHVrBu5MRH4PNWJQmw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:22=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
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
> Why not add a netdev_assert_locked() instead in __netif_mp_uninstall_rxq(=
)?
>

You mean to remove the extra line in the comment "called under
netdev_lock...". Sure, can do. But needs a tiny bit of a rework to
make sure we only assert if p->mp_ops is actually valid. Thanks!

--=20
Thanks,
Mina
