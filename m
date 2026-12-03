Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310453;
	b=lCSty0JT/pmKfGiHXNOIopL3zO2+YqqvWHK7ROq38bbIBgHN8SmIFO4gpNGp6YDQLWoe
	 izvh9DkW7oAO0W6W7eWiyLkqy32DEDaXQ0N9ZIJR7tduyWyQuVK1J87LsvzHAe03zVFL/
	 AlfEY99nI5UZnwAKD7nN64Wzb1W9BrpCbVqLAAkz1ADu9rIp3piBQsmpOO9laQarb0TRf
	 hzbo5DlDMgUU12SMSn5qV2J/aO687Fjni4t6cuIvCoRZCQO7E0lzAnNkZoN3pHH4sjpRs
	 mGQSEWqUWPneHWVAje/0XtA5HBptK3nq/53D7xZPwpwmJ4U78JEQpWAFqaBYqNi6TWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
	b=JNtQn2RCr0issQQnUWxVJU9Q6qyodLMz5cnJZLd+tRsKeqq505Cejpq6SYTR/dXCNnro
	 w32eC42NBEThUFhSx6mMf/mlHNfVY2t0gADNf1RHXoI46rJNTbS3S7LZ1FyqIjbXEdzKf
	 zpHZ0Bh05Bc4CuZb8lWSBerXIE0PkhxRH0aJKpPboysjgF2ne11DTXTDkLd/vngltxvWQ
	 mtyc8/mh3WNIXcw0vU6pb5UIRbFFBLdKEjETBUO1N5/C0kMilZqOEMbKXR8NNv/Omw8uW
	 wL9Nd99C7SeStvFU1YcpJwkoJyXrAR0Jmys4nX2XXnvssQ9imIQCg8Es9kQa0WYFwjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6xSVuQC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C679606A33F
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C679606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6xSVuQC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so125281755e9.0
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310451; x=1796915251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
        b=v6xSVuQC/1a1N5VVT6q+La3i30R29WOYTmuSYxV5z2W8LCv+YgdokMPucnNUP68lOp
         0SQgrTNd3gGPIbD+J63ImRwEgMyibryhtdsn4WbRjsIwJ62B5PBCFtnqHZOSF0r5L3VD
         X+Fxipe3dM0wkL2tPvoQsEmd0P8MKIGPMuG9P1V75CFKF0SFCG0NBjIQuBjU86+WRWyT
         /Q0xqAA8OxsyYgDxnPTiFX96KOl/PZbZwO1HKroPkRd1U3Hn7rSAuiMZ4Emb85dQm5pz
         t+wS9ysIvrqnLr1ibCCNQtgxbVgTagwM9vsh3NDXHsdmT9itJeKDWyJi9KW6BF+GGLln
         G5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310451; x=1796915251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdn9rt+ZlvANDbXSzxp9xRuw5ZaJgUaB5UO9petZaEg=;
        b=wKfgIoymAO0YwcGR6vvnumjmWRZhSgjtAf/p1FNhG9OROpkXPrABAI/Cmbz93TQ7Lh
         jIszyOV3a3+RcgV8pIM8XdEsMaAROGmdL6GDjkdo1W5I/QPJ8WiBA4uRXtaIfFEDuIOX
         KW2mpteEAx/uAHleBqk/qMlyETI7GbeCwfdOl6qMh3/AaXmnOqtfkPPzkcUNqzMhMX6B
         fUC3O8OAqmUAFdTc3s0A5vXOgv8pAyJIFPSkj0/ZoKFyQVn7VXmQzC9yZGmIOdWUAD5N
         niMVjQWcMZn0HEAT+bGWoLOdnmrMJNskr0kFj7s6XzcHuNokd/yu+Em1V/QsR0xs3PHw
         Kp4Q==
X-Gm-Message-State: APuU4Z9yhjDZEoTiryncUPNj7A/lk25yXSskLxMdOqYlSjeyyPg8O/mT
	pkkcot3ynzfEIKb1Ii/nt8MipZmIJsq/YJ+KEVk9lhJiFrOj6+SvQjG5gG7WYw==
X-Gm-Gg: AZFdTZcpRPeBM7WAwhgDrm6vSSkBXevzG2Ft8xTUPogP1KaKL7C/ZPKgivVKEYkEJTr
	nH/weWQrrStgvvFNSQHGlG448a1vkeBoujsMkNykheNOAarGqQ1BHarVAqeuvdPM3zzHe5c65J9
	KsKhct4ZSqrGDMnacTqxT93TxyXv4ZgTDIl4Unk33BQdHztpF2PECxBnyATpAaC1aryP9O7N6Jz
	MQh3olI7QdJYPh74KRBZZfdsGHYedsKg0Mb7OmawyRVKj0qLkdxwJhvaU66xmXq+TcoH0Vs2+iE
	piAzCTDyKCKYrA4eJ2v0GBTpGwyzG1I8eGw4kyM4ZQarsYmRxAwBh4pu9zOjnWm4PK/hEyZbdRg
	sRV+zEJ9G78VurKjtm3UkZPja3ubFdp/d/YA1QWe8TnTLPeDYI4/B0Xf3dQeLlSu2FmGEJ2+i7y
	e4kaPh91nUIa/Gk2KAkguS4HvX6WVtaCaTSSxB0CKE13jyW0yxRETxU4SHDxx34leSi4917YvgJ
	9RNC9P/U4YMp9gPnoeFucHJaLbOMlyCduQ0lC6lKltXQiVi0zevejjrxAK92LzYkdtuCD7TiVYM
	dgS0GTemMZjJfhB5Z93uJwa/gE2Z1bNVWJUNH6ihmtwRlQ4whNQnzVfsYOVV6WXPsPPlv6bpXe5
	fmce195qDpkoIsTNi0JlbkHCYO0ANEPqeDZ2ShtnEcAjKOr5kf1QY3e41nk3zsTH6lcd0ensHNG
	7OjT7Jgqsc2D7XGaeR9h4/c+c=
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bb8880abafmr1039363565e9.9.1796310451341;
        Thu, 03 Dec 2026 07:07:31 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm86477095e9.6.2026.12.03.07.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:07:30 -0800 (PST)
Message-ID: <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
Date: Thu, 3 Dec 2026 15:07:28 +0000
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
Subject: Re: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is
 missing
To: Diangang Li <diangangli@gmail.com>, axboe@kernel.dk
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 Diangang Li <lidiangang@bytedance.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
 <20261130072837.4191677-2-diangangli@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261130072837.4191677-2-diangangli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 07:28, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
> available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
> an RWF_NOWAIT request is punted to io-wq and can block instead of
> completing with -EAGAIN.
> 
> Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
> directly from io-wq can still create the map in blocking mode.

I'm curious, are you using it for something with nowait? Async with
nowait is a bit of a debatable topic, so I was wondering what's the
use case.

-- 
Pavel Begunkov

