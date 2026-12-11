Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023703;
	b=Gbz1UxzL2swbhpFqD0kr2QgX27jbCdR5mibE0mlvcN0H5t5ghd6wQ7Kr2LoxZ259F7kG
	 vTaP62NwlOrdfXf9jHjgErYwNGqKVQyQpudqXUYmDo0vbwuhQ4XFjARdZ/rLzWHIs+o3w
	 D4hI4/GU5KxLxcXAF7e74MtIFbOPbyBDVr9KniIYDtozZpEfESGomI8DQbj4yaDHSa0Q9
	 pO39NO8051hnSV/rYbEi6b3WBWs6VSBj3rcLvSvvbrvLX9LuJmIqR2Nhf45QEissMGjR5
	 KJ40bAztpllXqaGan/JZMesZrR6jE1UXjgeR5BkkL7ls0+SXlfKPnKHJFgQ/6gVbawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
	b=4JpCzcv9+ombqsQaadyvPosUB1T3V9o0uG6m7yfmDPQnjQlgxZuafW9B6J6/ivV5DM6j
	 IQuWV15fVqDYVc8XfQp+hIMeHbGCDFOPPh3HhTEtSS4Zo2FGjPdlP4sGwvywF9SEgq+Xh
	 rwqw+z8vnD86BCh65j3pgwfVCfeKzUB14Ij4f8SSVyY9yevbOLRLaBqAx7aSJcgjmKtHC
	 uc3aNwI1A+RAU54WRvMweWde3gJiPgfqG2OAZlvDVOBy2qIea8cWowZy5pqn4bOqYs5A7
	 MABRQKxLQi0fGxfTgN3epbmUd0QNu/ZzrXkRpyKDY6d08X7wLcZY/RIkxQyjy/ewLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LkMAAiFu;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCBE606A31A
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 21:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LkMAAiFu
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so2051656eec.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 13:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023702; x=1797628502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
        b=LkMAAiFumaRwegq/Uw/HbnIsyJJYZMYJY6ZL3xlw6om/hol9QBa2zQ4s8w2skF1MQ9
         II3YpvIbYLqPCKWS4gQRSG8ok/KO35pQHiAFzLx8XjB6CRZFjedB94Pgb06FbHpEMw31
         M0sOEHIXTLUmOyIUNVS5vPT78rMcaL5tX2ti9LOKIaBVpVnklCEQnt8Cn7SJqJLK1Q4o
         EkHpiB4RW6TDTN28X1Pl0scDbs0BAT/adIeu3Wr4qsG/7/rrVGPgRRGz9EBzzDvEE7DC
         xE1M87O9YblT72dhKN1RgVviyQdUloJv18MOgh1CTryhI0WsuBGOINPlRJTmAMiSTZ/W
         ZvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023702; x=1797628502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOoNcdw9OQzJvM+A7cG0JHSUxBH+vre046FTyCvxbfM=;
        b=Rlub/jnZ2hDV0C+jDe47wDOs05wRkWUiPdS6ucquKkM8sQcXlHwpasU8f94S2xfPfT
         LJ20rC6bidCZZvTefoMCSc6JkE6bKjy+UcllNbjwvRZZraafWgDCa047Py+VZTHivw1q
         SIsjf+6c8YThayhiXXDjrFRYNM4smnjXCwwrvrhQX5DmXod6EBrk+nEBufIY8yMKSwhd
         Wwh+RSA+oHZHeBX8YwIuibtTem2iciPhC8PKUOdg1kEVcA26eprTD1/S5nmfnOgnA2xH
         NzyT8GFkduxbG6/KYsuW8pDjaXXNwKGsy/SrWURq7/L26JzIe8c6hPBIEEX9hSRpcu2H
         BHXg==
X-Gm-Message-State: AB4q+uH9+zo+1JIHRtQ8iH32Du22hXYec2P/7ztHdlXgwrsg/RVWcUMC
	stgegx2cPTU0dvh2zglHhOuC5zGkxIWhg6T0N92CJ854Oml77Ag2BJfMK0l1Gc26ly0=
X-Gm-Gg: AZFdTZejAtgDEv5uSXJcwoMQKjlAfHZtXTDUsylc9HcaYvJcOWK/TZkFPZAdxBXCSrx
	jMw9YECEQx9tUce/tJ6jLLF5Ga/7zZlf0ipAbtGXeK8AzzL84AEbJSsVlZiw+8fsBZu61v9I4WG
	LCvR4SOsIQPSMn1tPzs30ejAnDiH/VhYz87dGLJkyaIEnhxM7Nc2G76ZqkvGmJk+tITEHFMAga8
	bAue5i73NXt7EuMPZBk0rcYWR3jUmqLdnuiw+DPbXhH7lITDuYsXc6cz498SubBg7G2y3YKf1WR
	yGPtQP+ua/OZblsdWYCG1B5IbsIZdPILmxGG4fmYevuCrr4A8tpmVnEOaqttOC9nwFmKgYroywg
	0HiRCsiRwssq0xLV8WuT6K4HTHjf4NlgY41gDtPOilAyUlcTCTMvFDM8JAyUwQUHk/znCe/FM+6
	/Ng9Zy/5IXIu8p78pI7jkXlrODEtDJdMGg3v+CmOkoTHYxMcY0JvWqrZQRN5hCionAn/JTSoi1P
	R2MfVVtzDz7ZDTbSjMdI67gAX06H2V9J5Zck9KXQFY+LGOrrphGijgvt0Ezw6LD/Yfp8H7SjWED
	RzD6KE0eFgBZaS71hh/DKW5ejaVAbfauZ5zN78eK5lafBi458tT/gTLgpMZJ3lS25GQVToKohGc
	9by0WI85Cx53npYKfOF2Jji79xvuaQOrgNc+KomN4JTPsQEzTkVtre30w36Zp3Hr3QIRIUR4=
X-Received: by 2002:a05:7300:818c:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389e36af8c4mr3141094eec.30.1797023702212;
        Fri, 11 Dec 2026 13:15:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e2ac1sm1196450eec.1.2026.12.11.13.15.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:15:01 -0800 (PST)
Message-ID: <7a7f3675-6842-4777-8b31-8a5662c617cd@kernel.dk>
Date: Fri, 11 Dec 2026 14:15:01 -0700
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
Subject: Re: [PATCH 2/2] io_uring/cancel: skip SQPOLL in group-exit scan
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
 <20261210160535.54513-3-zhaogongyi@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261210160535.54513-3-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 9:05 AM, Zhao Gongyi wrote:
> On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
> ring the task touched. This takes ->uring_lock and can wait behind a
> busy SQPOLL thread even though that thread owns the ring's requests.
> 
> Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
> other than the SQPOLL thread.

This patch looks fine on its own.

-- 
Jens Axboe

