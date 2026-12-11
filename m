Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994985;
	b=QRdY6H3mJMNE3b0wIcTif5x34CJrrFoOu9uxrRuAzKR5UP/SdkU9ICBNOtNPWpTGJ/bS
	 HZaOk2mrsR8UjBJ2YRLVRNDWw+6m1EzvCwu85wU/PV6sSUCVvXzyF+CuCj70z9GdtvuGK
	 7TxE6zAq7OlJjLdcK8SYCr4QyIxipremeMRWuDMRlwvsqPKU19lj0vLroEK0BQmIdn0RG
	 2eGm5w2vuud3Qpy8udZyShZ11tAUaoOI+qQvxzk229zmgN3TBXpwbKoMWnDs62cDhubDZ
	 791F5eieTurkZrP8AMsx++vyGXslwnvKrMTxTlxdqJYb9cZpBzPMkwrQUYrXO2T22Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
	b=GN3bYEYng//59fydDiBLbh+CE0qSnELBUOrizTZxxQJtiiyFTFRXI+dCD/utPOcjh5Qg
	 xl0GPeh7iDl6wXCmP1ep0KVyabAWShaVlsl71ladYY3V8oT20jE6nC9X2p36kF2YghG4z
	 Ur4uWXGcTVdlS21wHUhNUx07gTfb64sLPxfBnvnE4o0EobYp6p9jjhaKGUT5XGuWqlR4l
	 p2eetnqzXyPcJPowf3HWsKWByrNO/OHD8oiRSrDojodiYKxJlmevXdplH6cvj693oI7F4
	 ewBEOhvunKTwuJFQ+I5l9bv6g0e7G3/oAgJ1nIqJtahqrDzNoZf3oLC7tXs5lncbtDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13256606A330
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13256606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso642546e87.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994983; x=1797599783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=HHYcmtmTgpEDukEIikdE+sUMpYzybsqMVwtClhrMYbVZ+f5LpPL1b7QHYaJb7prUUY
         F48gqgyWuB41qIEXnaGpa+ePuhH9i9QfwuVRQ64nTwAEV6hRe2WmBnB1XrqrIpWo212x
         +YwxAIGkVVT15gZPFVEsd5J0JxdOGcemZ8O+SF849jvtiavRMNJVk9ahk5QkK+UElQER
         CWTGEaKo68HhKiUA0K4Xj7L9E/xrSTdlzy1fR9OYCPrHRjrwxccRscEeS5VcQwqby0tY
         UNkNDeHXy8VHLm4cehn1OC6QoZlZ1iWY0rtpSz/Tw97hdSCeaAq/Jjr5Am6Mgr5NxTUO
         j8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994983; x=1797599783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=TmTOlGfRbDnC5vpO2ovX8FgkFRB7MT/tutIDJbQz0akzq9w0pDeUiIchJuxPvK7ErF
         UEqu/dmygnuGvHfF4QJt478fqO3k5zCmsUYN6UaSK3rYN+MRBf/LD9ac/hS5KeadGDAQ
         c8VJtEgZHNA8Frif2EESKgxlQRsPV0unV8ZMXAR+bF5VQ9yPQXcrvDN0iPAoPRZ7cY21
         mccTRv9scFWxCnOgAX2AM3W7Lf1ELKZBSuz2D64lUXbAmwoZr5gIEp9Nb8dYR8x9g2XE
         fJlnC0lqhyHNQGw1WRsq9edJi71HDxP3d+zDRvTYhwbx5hOOyfnTYm/R9Z4OS0jx1NvR
         852w==
X-Gm-Message-State: AB4q+uGuhRX9tOCZ13EJ9c+0FRIr4FhYmWey0KJWHXzvxxBFYSBLtbh+
	74LhC5mo1nZcxUAjqrFRE0yTTjP2XBfnWg9QCvob+ULFu9dfJlDATqXR9rIe/g==
X-Gm-Gg: AZFdTZeAub1iItQ2/XLS9KhrKM86To/jTWX0NjFL0QaPyuC44Iq9KR2ujy5R/lHfAPP
	HDJzSKrvaAYnpZJALh56ijGrL2XsXTxGAUq20xHjlX/z5ooCy57dQ3mhbIvYJH469p6QS/hi7AN
	G5Vrgrv8j0JYUN69hW0oilncVN1i/C3OFimns8xna8afj1qN4r0cYsYbjAdNNzWUWHwMtBTC9rR
	POdOl7RObLocpj1u10UGNalT9sdgvJz95uchzYRe3vnw7tuqu/uBq5U2nqhPMbJFcARHQJ0O4BL
	EOrSscRbGJ0c5ovMCdx9zJmX6cissDdJI9DzSlKZgrra2C+yjWcA1ebVAVsWoX2uJXaT/BxTbnv
	5EtCuMlUnFu/3jXj1oltibdj0erzYPY3Ek1kgOtmVZ5spa8hg3I1XIX9zQbwCIcY79UjLHvTwct
	tdHT0eyhyAKSrHgPvAZOkpAFnn0wUMjhvnbQJ4KAwBa4fijf3y7dC3/K5NoVwssfuRbA50uK0fg
	xx0MA1jy+A1OqzHFZp4fgVPCmphwVsUsw4wE6clGZ4mMe/D6v5H8nKu7H2QvSfVYtGvUGPZsLOe
	i4N52FU04cAK+JX6DA1hpwfjTBTNFRaXhRi3/a4FuTBiN+6fGCltQPFPrGoDzKiHXXSrcTGWFNb
	scQWXmUGsKbwjKAEJi8VFCnvXjVT8h2udGP7pl1UYXZYNG4DApCLyYNpWACV6cibziQt93wFU3q
	B5bLjjjSWIfyQKvXkTw1F/6LSU+t7KJwxWQTS7EByT+XGy+g==
X-Received: by 2002:a05:6512:b9e:b0:5c3:94a3:883c with SMTP id 2adb3069b0e04-5c5054a1382mr699421e87.4.1796994983100;
        Fri, 11 Dec 2026 05:16:23 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a20511sm543388e87.41.2026.12.11.05.16.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
Date: Fri, 11 Dec 2026 13:16:20 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Jens Axboe <axboe@kernel.dk>, Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 17:29, Jens Axboe wrote:
> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>> Hi Jens, Pavel,
>>
>> A gentle ping on this patch. Is there any additional testing or info I
>> can give to help with the review?
> 
> Queued up now! Fixes looked wrong to me, I changed it to:
> 
> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

Let's not change user behaviour without properly assessing it first,
please. It doesn't fix 825f2764919f, the very same commit explicitly
says that it's a user's responsibility to kick the queue.

Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
enhancement? I had plans to improve NODEV, but for now it's a testing
feature, and it's better to avoid changing it in a way that might
complicate optimisations for the zero-copy path. I'm not strictly
against the change, but I wonder what's your use case or issue.

-- 
Pavel Begunkov

