Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300358;
	b=AtM4dJWnnb4BezXecCIV/TxrIcUELX/9iaQ2KcH4C3piVwJ9LPAx7tNRTD/gD7zeFnT9
	 +7Lb8jLjcIvkLv9JzIBmDiI7R+a1jvGJabRjWKrkv8IOYSGPu9l9bd/0n4QstFyGfbYqE
	 VuQV8b0bFlTd3DhQ8EF8c281rJ1hE0k92zEsW7pzHeAnkGoCTbG1/3PTIVileD54zdCW+
	 K2fYudlrVPt0jhcHDqG/KPT8oS0ugBmGf3BtP4dDaiD8ZptwLdnzPEjG2cNDcQu4HR+zX
	 uBmONOxyfpd46vkvOj/LZJ+HbOg2scatYhTIili3iM/Cu4HwKhl282AWzTtmk74u9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
	b=K8y92NlKzYk8wwRJtg8X7H1IvYamXIfsVERYAMGpu1oEKjbcoF0sX4/W9xHLTrWSLGTt
	 5ZBGhSWpLzwudwtC1kP75wiEt2zM/QP9+Zi4xUBWEw79JHhyqEvhkIhX4sYxkU4WnVwt6
	 lRxiDcRdqcrVAGjdMR426a0OQ0XzcfVQtfKTzPY5V7kI1qw3BER/wqGOuwmAEtK46K6AD
	 GsC4IhYxixZ22f5WsuvaXXMEyn/AU9OsIrsznIpXh1GRlRLol0rE17bndpWP1qNKJgYvz
	 yEG9FMcRWHAiNA29zIbHUb9fkTsgLWIMyyroWDnheGLWvxkM7o73sha4abYFUgl6VEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YI8SGA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A48C606A32D
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A48C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0YI8SGA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so134522425e9.3
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300357; x=1796905157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
        b=W0YI8SGAuxdM6xYBx2IsN+rgnqbLxhUyLFMGvrFS+2X1nbBpm9Py228mYLkyughE/G
         QH2G6BmOaZ7yz8zNb/45VPUV4SpgCa+38K6VyVEQpvCUF+vI/JYWJQj3/guH51GBjQjG
         vK+Az/q1nY6SD+ghKJgMz6TV81ez+8g3NiZ37qBuFONtODL6ph3yBL48hD36yvPWkQvC
         MjxdTHirjOeopqb+rMEFXr17DlOWuPrnsyyXxCFs5m/qu6yB3kYOf5ORMdU3si/FFnfo
         3icBP2yu29Ez5ZC+LNrxpttN9ZlC7pJRriv39CV9p+jT3Mnh5pvkJBVuda6PkQPt8yUd
         APEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300357; x=1796905157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFR821R8YERkY4BLeq3uSBwcDRQxUvSMacQruDFmrVc=;
        b=Mix13AcB4x9vgMVVdWV0HaUDew0sa9L+7A2D7mdGTCdReAYr9FRu3sH+LIRiVz69Ca
         Jn9yuqnOVtBczPiPCDLhcpjt4ibNH8gEF/YIsdqmr3K+4QPIA4qfoYyS+ncPkfUG9Xnj
         9q6DXDpB+RcWCuD6ir3zps9kPuaTLvrxzg16B3laEhRa5IufjxbhhuigBZC1maftNi/p
         JEFZVKC49l+AUD1tu/Z5CI7sVKxkc1Dc/ngquDcQCu9XNMpCMnewVJ44fM5jzfmeWW/x
         PuVIQPRIShYLNoz9UbU0/kGizjHz+j7KBDJ6c6miK29x86FgrCjymov6MdOP1bVoqjFt
         hpZw==
X-Gm-Message-State: APuU4Z8AzuFldvKRas9ev/ro1phIEeP5+oP/+iV3+uubfyHdTCL6OLRG
	SDbtZ8StzjqFx0ys74OMe+gWfPwOr6bRiMoppPrbqZ4xgLuPf5KqFTdF
X-Gm-Gg: AZFdTZefTt85eWqWCkTK/qDAqeqx9qowXcHf0PN2AGnPYe+gTJhJs5d0Rarj/9bWggJ
	HtQgl+XAMXDOelNfbIEb3qgM7vb6HP9TiYJNU/G7n/Xck5iKQz7odBIy9pOG9i0HlCkkM3sOAyA
	HtaXdZE/iBkz/9LDkq9zT3G07+npaGAh3tOJx/wDMia4UoSzh1AQ/0dbjNFdq4R04Fm7tEfri/+
	k7X39kutkjPLTf/vqygpzyWsqhzJzC4HHZch764rhjuLRs5RCZyiEFSPPMANQdRg0h8iD1CnTp1
	fdna8AjZIZ72ZvKY4fXSL3Fl3Tf3EgqEMUb2ha62bsXRcr9xE9MZsJmnxf4C3ZWcDn/L46kWdRy
	aEJcVwBh3KS0HVwT4gs2bisPwx2zTI4yjf55KigmJ3rpUeYBf+ufBY0+QasTKACSPUEgk+iXSzE
	kqb8rakvQafHBdN9yE9Z/4DAmxSn6xbNFD4ynlJBrab5rXjxncOJ3ULMZ7cgvymef5YxpNzRm1h
	tgXeaGiI+YG8vRavdZvaNGYoGv4AFBpCL3Ao9J2x89XaTNeysl4EQnXrH8S2JTcHfQDIWfgDs5t
	sloVU4CJpzv1wR1grq8bH1DiyehsULIxtcTp2dU8zEdf7Qnlzh83yXHpgUeueJOZJT9ldlX5eFN
	Xes3mCFLScHVcAawpAn6g8fU+gDm1Q9tVyX9d81oQumjW5laaa5RuBpS7T4eIgsFtnKTs7fSQPD
	TKTx8=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr848653905e9.35.1796300356688;
        Thu, 03 Dec 2026 04:19:16 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm55792635e9.15.2026.12.03.04.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:19:16 -0800 (PST)
Message-ID: <c4a43fb9-f787-40be-86a1-8c5628a03ed3@gmail.com>
Date: Thu, 3 Dec 2026 12:19:14 +0000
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
Subject: Re: [PATCH] io_uring/dma-buf: reject dma-bufs larger than UINT_MAX
To: Bilal Hashim <AeeSec@126.com>, Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179610714926.42980.6300011710027404841@126.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <179610714926.42980.6300011710027404841@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 06:39, Bilal Hashim wrote:
> __io_register_dmabuf() currently validates dmabuf->size using
> io_validate_user_buf_range(0, dmabuf->size), which permits buffers up to
> SZ_1T (1 TiB) on 64-bit systems.

As Anuj mentioned, it's a problem of the block layer and
Keith already patched it there.

> However, when dma-buf I/O is submitted to the block layer,
> bio_iov_iter_set() assigns the 64-bit iter->iov_offset directly into
> bio->bi_iter.bi_offset, which is a 32-bit unsigned int in struct
> bvec_iter. Similarly, nvme_rq_setup_dmabuf_map() computes the DMA page
> index from the 32-bit bi_offset, and bio splitting/advancement performs
> 32-bit arithmetic on bi_offset.
> 
> If userspace registers a dma-buf larger than 4 GiB and submits fixed
> read/write requests at an offset >= 4 GiB (or crossing the 4 GiB
> boundary), bi_offset silently truncates modulo 4 GiB, causing NVMe DMA
> to access the wrong region of the dma-buf and corrupt data.

-- 
Pavel Begunkov

