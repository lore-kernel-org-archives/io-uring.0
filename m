Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860252;
	b=PKvJfbyKG68I1PMHkUnWJIBHFcRbOUE5CpyjCxayIoNKKXjPgSfw8S492CZd1MYN5trs
	 u/jhlIejOMZHJc9wUE6/tQuFCVfbyTXGnWBx9ctU45BWL326eQhm+ZzyELbstvlSbzeYu
	 94Pon842rsj6jzdLpKXdrtbnXYiEDLwJrasdzVdflG7iEmgvTt3t4s8GLwS/wRmUZ3mqU
	 r4dJW8U4WX80YuPg2gtWYgd5kIH9u33Ybiy+2zyC6udp6DL32AKeCT+9PTjnUxrcyRy3m
	 XRQo2O9jNHm0UjvVPMyxXJXRx+b2fXQvtzoXqHv3xLpiMbwzITF/hGDIB5V1oGr2uWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
	b=TSUS/X0obFcbnn7HXpwZfFtdhYkm84mpw4MWhCyv5fh0qov79V68zSJjeFhxxYQF9EqQ
	 YOAGbyd21plgNPPcx6FvxqNQhJ7apVpE2KnHLBrrmADPngcyZ17Wz0zBV4xEZYUBP0maU
	 bqEzvKhLHC2vUIQrqPhXY6gqEoJAwOpRmgyh9fPVAtOe5pG+Zr+cktUB4vD5rfRAe4EyM
	 Ic1T67knvfbRav/s35QNLjv12y5v60vuvsaWPS/OLHxHbv7J6mgXmFXAfAdvKRE0+WoCg
	 AGg6G5/FX1RCf+O3STZkERLZgwtFybIbA7x1FwPEuVRTTDfDwTl4ad+fRBxHZmb02sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JacCp91f;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9299606A31A
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 23:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9299606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JacCp91f
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso3042961eec.0
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 15:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796860251; x=1797465051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
        b=JacCp91fy7V9MX9RHyFaevknyIyEhGTNjaQUwaeQDIjozmYqCWHd7VoIxpsxFa0qow
         zyroh3mED4ZM3/zx0NkUOUBUNEsXyWMSxxiaSjYvwLZ04DO/MBUAgWJHG/vIEL9P/78J
         sWKDeM+VEFPZlMlZqqWsG9qXWi2gSDxSi9appeBF2dLeM+fRtV9X3vCV7qfFQZYnhAAe
         5qbgLIPuQQM6kyfozIFE84e1ybk114Kh2OqdFrlGx4N4ffdGw96sFZ72gNp/22zkEBxl
         HLMPBTJ2eqzpKlhNpos1xdVw4ikMqOd5lwGpfwT1mXLDKrpugZOxwpE98qTGkphbuRV1
         f/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860251; x=1797465051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
        b=ydihGB5DpS/NNUQ7nq7XKaFpzh8kJyh7w2jFX7YuJlHVyudK/BhjIq8T0i9/ue2lwf
         lWEYIJbXeu8YHFal00P5oea1avdSoHyvzmy4DyVLxhTIO3dfQs779sI28Iz/jSvDdwDQ
         Cr9WI+U1VfXEpvPdSNzy4e+TnkITugo6/gQ2V1sCl+ZErVJsUXI1gI4ff8Wdem+izvgW
         Yvw9DBVBXgb1LbteGGYHDMdmEdGsxqa02xk11KmMStCi8N4D8oza9WMETCGiT2RTGUWY
         FFZ76LkDh+r/FQ3e7ZTZNA6B8u/Ubzg5fm/1BtnLvx9vSAMM/RrcJiGMif8xtnP1IAlG
         CmZw==
X-Gm-Message-State: AB4q+uFnCj3sl6EuEKaNv9dfV4JDZU5PaEYj04eE1xW9i+/daGRJcUhz
	v/sA0oQU//LjC0KM27Z8cF/KX8sOFad9j8/Aof+CItjVF2+7w1Y1Wup8FU64Y7WyOQ0=
X-Gm-Gg: AZFdTZd18nKE6Evwwi+nBuRutJmQE0x1jor/DOjQIdajr6pt1cdG5PFWkTKhWYB+NYq
	tGXnDJeNjY5A4+E2dfAP6E/wbx+hAc+wMLK6jB4djHj+MUWjyMSgOj9lxJ1whZoGlaYPfTuHFI/
	rGGtIphac/MG8M7Rc/u39JFsIUuMgPe/UNzthJ+lEaJNVZiOnG7FKUjmkURF8uX+HfLK68ACaZS
	6Xg611bmeV4wk4bjJ4uSEjmpmjEAzrEgvUVUYok+cIB2DO47DqKe4wM4CHzd6+XQLyho1/7QnAc
	+YsdmXiWna1JmtsHcZNOLq7XmHMCGgwR9OIlbw6Z8zb5bFfgNIi4KJL0FIBQeUeGV8I7qDLHrLM
	+sTBQQc95mESiEmBmZPQkiDXpPKcK8VF7vJWqv8Oqi/QzHz9fhau8mpjZxyzqZD5tp+G8UNe0R3
	lI7GlYsaXjqNTn2o+EXzbKCkBRBTw7jxxOhbltbFCHSrLnXWof9YgLD7BXeZ4S+TCvlDbpu3o1U
	RjDf6bxRBXmWxnPyFbjCT/dBtfz5scSApPr6xZwga7/AXin1cqTQ/Nw0KoJR41qSKwfsN1HkVch
	gDVADPuu4uA8vFgv4Rjjp8ZMeDroFrK6BPjWNKa5zG81d6nb1UjVSv07RMV67SzBIdse15BGrf8
	Rfz2VgqH6CDzizMjEVtv8Tmvk57EC7ddCEkmp9FoKdz8RyaE=
X-Received: by 2002:a05:7301:4205:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389bc5edd22mr3976584eec.36.1796860250723;
        Wed, 09 Dec 2026 15:50:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm12664397eec.1.2026.12.09.15.50.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:50:50 -0800 (PST)
Message-ID: <72f35cbf-b1a7-486b-be81-8344123d5866@kernel.dk>
Date: Wed, 9 Dec 2026 16:50:48 -0700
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
 <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
 <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
 <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 4:48 PM, Phong For Work wrote:
> Hi Jens,
> 
> Yes, happy to turn it into a liburing test case. I'll send a separate
> [PATCH liburing] with the test under test/ (using the existing struct_ops
> skeleton framework), with a skip for kernels/configs without
> IO_URING_BPF_OPS or CAP_BPF.

Perfect, thanks.

-- 
Jens Axboe

