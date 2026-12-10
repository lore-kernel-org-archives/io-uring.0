Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937924;
	b=AKNy5QOUwnEReL1bi3HZaS/bhYnUJnKgA3FgBNx3qU7ql+JRWgEGB47enKTZ8YcgMXcy
	 Rd1TW+WN2KjVA0O+rHdlVdcS5BIrFwBhyr8jSXkFTK6Z2fQjJa+cAR1bAgqB5aPJnc1vJ
	 ortHA+RAFSmZmBRPLQ1Yz+ieLAAKuE8mqqi8RfeW3JLfAKkHhhv0OZEFSncYVFc5GFVxf
	 vtfBhNoNaaR4f+r2L4M+/XbFmh/h258tcH/IcmGebKbOKAzfEJJsWUj9ou551PwBACP0F
	 v7UqTcCVazqhtuzTJaI2pzTUYt/d93gX6LEQbF2/07iAByq5jdA3N/ue6R+bzv7/gBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
	b=u0LsFzOCZFKj1IspU3m+OLRe9IWXfpOBcBFB/LgMnbQMoFP/w3TEUf+sOgZJzoTxmQgr
	 i8O8aFvItAir2p2b6pWvpeZwDfI+dOaB5bFhR5Q12BDDWqmoCfX9xjMUYUo7LhZoOTgPv
	 hcTG+p+s4kJxNsSOicwoW95sDO+UPcNY8lUS8VdCO9sk84Avt3q50EiP8PsihLqrb2xNI
	 09V6sPIoYcs0fAZmBSMycYBsdolyEjnjbtjqKyUO6sOAirv4vNqEbzxkQhgq6lmdhcm6X
	 cOBOaUsplWTAWpGlhTQbE+EloXNX9T8syG/EMD4s43b4HPcL++aGu37d0WBdmmlEXKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66D9606A327
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 21:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1010a12.1
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937922; cv=none;
        d=google.com; s=arc-20260327;
        b=Xrht/ApCEPndfzfls8K/brDo+YQ5hR6zqBcE0A9XNkQ+GBjMAS/K2gAsdtW6Tyr7r+
         re0+p0P8DvQ2BT2elxU733kiHiKzKKpv4unsh9nzV583M+KHvO7tDZIXbbund+vIZJbp
         7sX/ndzZz0y3WUyL7RFGYEI2gAwlgJDOvNUc3F/IbIAE4IG5Nx1w18VsBMyo3iTZGlSx
         iAOjzRaIDnXAftKZQc5seU5EmOws31qH90vhh3BsULBvnOrT1G/jkrWT2rLNHS1/rekA
         ndcenGJWWZfdTDdq1FUptvDppKIifTNBWYpCjfRd4fuizZtIpgoJuMiOPUV4Fi6rIy/H
         CiGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        fh=cf1z4lS5MekKzQoxcFWyCMNnW1a9rPu5VCYIRXd+8ag=;
        b=pOyPG/e+2R8IKv2CB5IhC5h2PLZsPWTUhzxn64KNIeaq2/4EzIXpqWbvF3x8wzo2iM
         epfhpEdeAyFqqnxnCHmxqdjtBoEokRSjpPpZYWiHOBGVP+WUT7xxZz9sk65a+S8PUnbw
         ddclNvepYBQt8rvTQvWsQJA0pOCk0WSPH/N1PXFVe+lDul+3dqHdNmuumUBzElkrFdDN
         d3NW/dzQXSgxC7JSMTNeJOTducgtpQY4x/nm7XcJEEN7E9FXVZGkp+mQ1EMRrAkY+lxU
         E7PfptqSAZkt4twldPD2P3bZ5TTyTt6iAl0EUVKNzHte0V6To7E4ZoXNJXo2+ozXp4dc
         zURg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937922; x=1797542722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=mQ2Z8dgEGL6CZszEQMYpXDc32W+R8aFkAwU6wf5H27vkYRddCmiHaO0mKprXNwIK0z
         noOXEP2bkpcQ0awFujvb4+NADZgPpEhQ2KZssQxX7cdMmdk1S15EqDHIhqFyA9IDT+jR
         5ZVrzWIrAkznpDQyhWyvfWDiLPv6Gj4jgzPCStF20ceLswLLpC60X2GputHttbEvbMkq
         RcnR7gxxDfMXvz0UP4h2Atfb0Aye+7a8YtjYCDQk+7Y6S6jnCzQ6b+BtPdSJf39U9fSt
         1Cr1dv2TMYhnMnkK3dJySfrfhU7xt7CjsOmV2sBB5Bo5MFsps0uL79fG0uhbzJj+QQll
         o2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937922; x=1797542722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=icc3MUrSvvVAagusCIa2JEJ+mMOiNkbVshF85cPnwECpno2pa8EZYqCfDnfRaPRsiz
         j5hcrRyJBt13XO1SLIDHpms0KT8mfGwNFlHay1zgb5AOESxQFj44rPePUuhrBvBgQpgD
         o1LllHW214K8Tf1x/0A0sz/foqqInr2zbYpJhgg/mxB2h0cLgrBFFmzHxw6zw3jS5Hx0
         Fpz6gdCSay3SzYW9O3SBNSDXiG/0RaFBXDVOQSvtB0o39YXN/8r2CjZZ7IyAQOPF/+aX
         J27PTS0DwhnIEb3426qgKPYgxqA8lVfKVySwURmyI1nJP6Ja0+TU5nWnJFjbllnQcSCM
         oSqw==
X-Forwarded-Encrypted: i=1; AL+hErEuVN9lMX+lTEtmNRvtfNsBjzQPxQVPyvmDOnGSqZGIOQPvrPPCnNSJJrJA/dM2p25IjhaE3o6H2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCRAqHj1ti2GfbUiSKRX9rkM9cpsGixKENqjSJ4JtC5vzRJDQX
	JfDLSD3xAhXArnuCine7E21J0lqDN2BBTIJKmU9vIzQ4i8tzjL+11mMvAEZ5lZZ3CGMwgJYVCpo
	q+NyJrLtH5DMmqVf72OaRpKHtTdHL0a9Xt+S9ymlq
X-Gm-Gg: AZFdTZf33duQIG+iQaGhlpaLqJVAmr8CPuvIfoPuDLNTL1aWLPY/RxvIeW3WyIJA2+c
	afpFhjN/T11+LzuNzz1Nad9OrEfSH1EodZ4gb6dBIEK8wEu3kFYVm/mz+Oifp9lBGDKA5V/+fYy
	wejaFJGhZ5SxUddV/Jzpc6qx3W0cnvJxvPjiOyAqCLEp0//dEkdxhDiWAupqnius1oSxRV1AvyS
	DAk9E0jutwtsqu6RzyNyEmLrST5rFD0IqzayF1TK2/P/IQAsLw64YSR/N5w5Cf0p7F3/QbZV9R7
	x5ytLxWjuz2cI2u0seHBvk5lWRphElJgpecJxKfaXo6Zt5KLEqF/V9QPHapJAMCvPBoBMHwfY6G
	P4SfhxT0wavAJtQVcsdSgq9ojbywMLo+uUOQx3iGL5VlvR0kOaFU47eCeOli9RSy4maoQaaZQgC
	Vk+jO7/KUiX7+GoMlP6eewjXn2pEhFl9076ibdLu8lZSTiIHKLpG9j/Blfk3LivnDSAXlTxg==
X-Received: by 2002:a05:6402:c4d3:10b0:6bc:c22b:33b with SMTP id
 4fb4d7f45d1cf-6c1a327edeamr2281a12.20.1796937921680; Thu, 10 Dec 2026
 13:25:21 -0800 (PST)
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
 <20261204231030.3815575-5-almasrymina@google.com> <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
In-Reply-To: <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:25:10 -0800
X-Gm-Features: Aa3M54oFeH5n3FLyjJFxGTM4EmUEUPG4mAOPI5DTfeZ9czDmNe_6vT_UWeBGmTk
Message-ID: <CAHS8izMHw2KafqxGT3hXJfJFRQ9jWKhYFbyfkiOpL4DYvB21Rw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all
 device bindings on unregister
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

On Wed, Dec 9, 2026 at 4:11=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
>
> On 05.12.26 00:10, Mina Almasry wrote:
> > net_devmem_dev_unregister() currently has three issues when tearing dow=
n
> > devmem bindings:
> >
> > 1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
> >    calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
> >    grace period, racing with in-flight net_devmem_get_binding() lookups
> >    (both direct on dev and leased via binding->vdev).
> > 2. For RX bindings, it skips bindings that still have
> >    NET_DEVMEM_BINDING_LIVE set. If an RX queue fails to close while
> >    userspace still holds the netlink socket open and defers unmapping,
> >    net_devmem_dev_unregister() would skip it too, leaving the dmabuf
> >    mapped past physical device unregistration.
> > 3. It checks !netif_is_queue_leasee(dev), which is now obsolete since
> >    binding->dev always points to the physical device for both RX and TX
> >    bindings.
> >
> > Split net_devmem_dev_unregister() into two passes separated by a single
> > synchronize_net():
> >
> > - First pass clears binding->vdev for any binding referencing dev (both
> >   when unregistering a virtual device and when unregistering the
> >   physical device) and clears NET_DEVMEM_BINDING_LIVE for all bindings
> >   with binding->dev =3D=3D dev.
> > - If any bindings match binding->dev =3D=3D dev, call synchronize_net()=
 once
> >   to wait for in-flight net_devmem_get_binding() RCU readers to finish.
> > - Second pass unmaps every binding with binding->dev =3D=3D dev (both T=
X and
> >   any deferred-unmap RX bindings, regardless of whether LIVE was set)
> >   and clears binding->dev to NULL.
> >
> It is hard to see the forrest for the trees. It would be useful
> to rephrase this to be more focused on the main ideas than the code.
>
> The code is clear though.
>

I actually think this is pretty focused. I'll try to make it more
concise in the next iteration.

FWIW, some folks really like the extra details in the commit messages
for better review and for future git history lookups. It's pretty
subjective, so please give some leeway :-)

--=20
Thanks,
Mina
