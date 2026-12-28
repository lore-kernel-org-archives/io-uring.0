Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456881;
	b=qTxnA/LQhUydB1q7rufFTR9X5gW/BYHRPLOCVYU+j5xNZrIQNHfSik7Sn7cp1ZwXfNl6
	 vZXk6SkmvptohWV9pRj+1WHAiF3bBs4YBHhwJgsRE2EUWYedyJubGXxwdYjT9kGS31igo
	 ZIYhTJTmihW6vw3RsVMt3b6wmtji/oUDQATE2VBBJtj5gubo9JpZtwdG3oRQI8Octh/gA
	 BpHjmDniYwHZp/REP5k+VhBVtiPhq4QzzZ1SulsTbMyVkNrkMjoWAbLLOW8l52X774W6N
	 2zVKRxvLVPvk4tKW/QxuTVlKXa/1O1Pw7HuSwrLK9imu7FVujtoTwqX5bJN4Wnyok+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gzTOJ59N09bflqnnPiMMtG2WP7b7cgrg4Oep1CwiSvs=;
	b=ploLp5Df1INy3L04RQ5wlL6dEw3S0fBb/r1Yjk+2Yroq9cBA902b/AUO4zJJ2TQEPYn9
	 T9dw/7ZnEYw24Yo+dSBlgq67cBZdwwhZs64RX7wsBRVGeHUjhl2hdiAGL6VfmV79AXoYI
	 8ccsWnVpCKnR8qCZJsAHZogT+6hQlmryECTLRwsciymij4WXdocYhwaL4gHy+iirwB3H0
	 XEYH7g8inRZ9yPk+YEX5/YxCnx0mXh0Zg611Oq4F9fQkgLZvRoxSoms/zgaFHdJuAt/FG
	 nGP58OXedciDVivKWfBLLaq1d8AqFPlT9SAa9CBbCOjxXCYTxPduwsXnMJqy6hhlX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBE6x6qy;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74423606A31F
	for <io-uring@vger.kernel.org>; Mon, 28 Dec 2026 11:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74423606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBE6x6qy
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso36870175e9.0
        for <io-uring@vger.kernel.org>; Mon, 28 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456880; x=1799061680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzTOJ59N09bflqnnPiMMtG2WP7b7cgrg4Oep1CwiSvs=;
        b=hBE6x6qy5E6Uftjc4tbVp/TJNwxqNJfvkdWjdr4OX9PPX/xa/3AYSfZZtGU/efpbyL
         mfueY3SpD9zRUBu0Jay2JO0gup6tpy8h2vMaHEOBZ9zQd9PE/oD9YPZjbSl6fDj6crh6
         ciXWkaNKbt+3oga1DeItAIqd8Q1sKazTHwOD34qJB5RmcvLzk/Hsw7eZ+uSNA2NekDey
         BviSwSfSLiNwHsTs1jtEEMo+faaFJg3CbZb0QuentAELz8VVOYGc5AckF/QZwlgO/XB1
         mE0sPjuPKpqbc/PaAXN3S8ySuy1l/UmLc66miiog3He1HQbZAbH/CtMyQLZ+Yc592nb0
         kEBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456880; x=1799061680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzTOJ59N09bflqnnPiMMtG2WP7b7cgrg4Oep1CwiSvs=;
        b=Uwb2D1j+NjN6Ih3uXSpmo/T6+4CZ3RmCJTSn3Quu/z+J+wrt5c4bYeQMlz1Ylo80KE
         ldVxycgRy6tarnttN11ZQpjWRhgE6r/asA+hszY7S3PoAevGKn4PAO3RQAn8DNYQYOpe
         6EyI4wApeUAwpK8pQE1ZqeRaL6pOdAHOS+VMUHwLKQVFn2B28p+pA0Y1G9O+/GglADR3
         /nl2cIb8UYFXytRsKDxEdkNL9EIxuu3wq1hWS84SBnV/e1gI+uXlhtmH1p+v9uKRYT9a
         eQnMIAkoyl5qulRZHm2JNtmtG0RWV3TokYm3hSowq9T6sDoKMBKepzuBQ5e4On6l1z+G
         LhWA==
X-Gm-Message-State: AB4q+uGAaw6F68oexldMkRzKZf9tiMv5ZOqxIm+VNN9zjAnors2odasQ
	98IdGHUAeb/BEFC079IgfrAkaQcqveGDGSSCN8wCpyPNVjzeJ9e4wvKc
X-Gm-Gg: AZFdTZeurgbCN7mVL6NC+Zf90cK60AWehm5jfXOOtfyEQ/YWIpi6Npe0+fRtG0D9t0q
	e6C2Ks3MuTqHRIMxjs9B6/PBtVVKzMcPnifXDTPX9I2oncmVdFsvFDRZiDx2iC0x3yMJiyAnQyu
	SQ/npQ0zu00UsuR4y+dzOF7mKJ8FCHFjDkc/Xn8KDYI7V19d3DwFySzoy4/b5AW2wQ7v8Qn8N2V
	xqttu8YB/SGnMh24U3KpbrOvRQIWXqmaNWOylIMuStuS5tA2ABHAs+Px051yaD6oTyNBmoMlyGA
	0Jo9RzFvK5I2eH4xATtZ+e3BBtZIqYJbUaJ8ys4p0TGVo7NPp9t4WqD4sl8UF2icMv0Iwj5DyhS
	LozMyYac3gplRSsN5O+rxlAsYfMasgBVJTVmkEWsRc8sdhVkGPwruISzUaA0d12wbmpYP5+v5r3
	opGq3Q7I/YvgSjUPvgUbl0ecmIqFDxdJAfWPdBRo9Ji500MJvcxVUorrvvEkm65uR9UKUeAuI8B
	mkrFWru/a69MLFAY5lw8ci2r0KRrzKrqyAzU/hzKN02hga+jbYRl/4n2U8F9BDwA0+dvLzVUeyx
	4IPrEa7keiFQ/uBG6W/F2gnue/xhRnFLmPfByYkqnlPCENQZ/aMNv4kKUn/JYoPVmJcFZQuLld1
	MBva97zIVOxA9OGEw/zDfHxC7HHhe9zsceJ85u/MYv1ryD3ELCaR27if6HuBeMM54o1z+2yVr/S
	Ac7hIHh/0UZEuP/ttkkCcG5ZzVMCS+hMQSnyxDBRlXk64MvA==
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr229636575e9.22.1798456879699;
        Mon, 28 Dec 2026 03:21:19 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm247819305e9.0.2026.12.28.03.21.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:21:19 -0800 (PST)
Message-ID: <2c859296-7591-4c89-93db-c07a0d4008d0@gmail.com>
Date: Mon, 28 Dec 2026 11:21:03 +0000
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
Subject: Re: [GIT PULL] io_uring updates for 7.5
To: Jens Axboe <axboe@kernel.dk>, torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
 <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
 <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
 <e4a8b271-22aa-44fb-bee9-91142847a214@gmail.com>
 <9acbf5bb-520d-49e0-878d-010e4a5ced16@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <9acbf5bb-520d-49e0-878d-010e4a5ced16@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 18:01, Jens Axboe wrote:
> On 12/22/26 9:04 AM, Pavel Begunkov wrote:
>> On 12/22/26 03:58, Jens Axboe wrote:
>>> On 12/21/26 3:00 PM, Pavel Begunkov wrote:
>>>> On 12/21/26 20:41, Jens Axboe wrote:
>> ...
>>>>> - zcrx fixes: reclaim returned fallback buffers before failing with
>>>>>      -ENOMEM, and check the DMA address alignment of large rx buffers.
>>>>
>>>> I don't know what went wrong here, but this pull request contains at
>>>> least two commits that were not signed by the designated "maintainer",
>>>> change user visible behaviour and/or user api, and were explicitly
>>>> flagged as something that should be improved first. It's also
>>>> concerning that a fixes tag for one of the mentioned patches was
>>>> altered to nonsense, which tells me that it wasn't given proper
>>>> consideration. I believe it's not the right approach to hastily change
>>>> uapi, which right after will need to be worked around.
>>>
>>> It's not hastily, but when it's production issues and a vetted fix, then
>>> it goes in. We can't keep waiting weeks on responses and fixes. If you
>>
>> There are many production issues, not all of them require a kernel
>> change. What concerns me is changing user exposed behaviour without
>> properly assessing what the issue actually is and whether there is
>> already a solution. The zcrx patch in question is not a fix. It's an
>> attempt to improve performance for a use case the interface has never
>> been created for ("zero copy" is in the name), while there is already
>> a way to deal with it. Merging changes bypassig the maintainer that
>> will tie hands for optimisations for the main path is what I object.
> 
> Then be a bit more responsive in dealing with some of these, if I don't
> pick them they often just get lost on the floor seemingly. Like I said

The normal way would sending a ping, or letting reply when Juanlu
reminded instead of merging after 4 minutes, and even then it was
communicated clearly after. And all urgent fixes were attended in
either case, it's not a timing issue.

> in my original reply, just send a patch against the current tree with
> reasoning. It's merge window time, wanted to ensure it wasn't lost.
This approach of patching in a rush during the merge window instead
of designing well only creates issues, bugs and friction. Please,
consider cooperating instead of merging code that other people are
responsible for.

-- 
Pavel Begunkov

