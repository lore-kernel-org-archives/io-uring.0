Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591146;
	b=eJRzzuoPgWGWrL+z0L4/G91dVXLqDvmTGC3AV99ZaIUUYJ1hDqGAO6AYJyqI1j+xNcVP
	 4IDH0HKAEcTE3kfwlpynCe3K2cbqDrXeW8SfHoIUexq9VqJIwxym2dVVjy/vdmwTEyxwr
	 l4WbhHCfTWg1O7/rJ8wnPYI4S8FEiDCCPuVbEK7LjBmE+w/73TyP3CkrobOUB7xu6FGEF
	 1rpy2rWO2oBowjWKPe5dXWWcw7nchuw/KX+ZSXWneVWXGBtS7SFcUP1AxSvRddsdqSWBv
	 moHHes1upzHlCc36jRzGKmI18wJDqfuvzI5qkPOfFvWX4sIFJZKvqA0xhwLKqpoFg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HJyufhieyHD1BSAFJHHZH0XXh3aeuGC84kYPmGmaUjI=;
	b=hIWDuDdTtOwQet3muawnvs2aGrf2MuVMS/urb9+PGtAqWheBMIB7zn0mm5jrFAsqx0Pi
	 Gnm0vPfO18wrCi+NyKjYXorm7jGJlw1iCuNYqo3frmRQt0C6t7/l/Cqvo+qfuvXjeW8JX
	 Nf7oaF5ts7tYwPyS447ndzdUqgWf8Z4KflQ457A2+oxZ2T9rYgrifr+zuvpted2VqjzVZ
	 eCeLRJLdkanXaUBLgzYIn7tl9Vf+RHtYD5sH1ZUUwux05SL5oj2DYOFEkkYOXgJvgernJ
	 IsA7NG/ES0o8YBvL8nZFFnW1aT4w+daoCWPJPKM88IWAL04/l841azCTubghjvzeS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nngOWPsI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A06606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 00:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nngOWPsI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so12924100eec.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 16:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798591145; x=1799195945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJyufhieyHD1BSAFJHHZH0XXh3aeuGC84kYPmGmaUjI=;
        b=nngOWPsIgV4YRr7FXOGd612QM4cJ0fv2woFPmmoqIVgSvD+GuUQ+BUHF0erxZXUYn4
         uLH7RzYxIcTTl9Ai91He1uEcEAmh50UhCvwp/VdwgQVoNemN/6f7YolwRmjpOZv5Gcay
         XtEyeKzAtzXCBaFmj/qCSqR68Gaxi2mTIsLXvH4qyePvNqAU0ByFg47wd7Un3P2tOOMo
         q29xhoetj+TBcxX0V4XKAb/OiDOjpmwAhXIKAf15Dl6N6iolnfk3kGnwoQUMdgTUCVPo
         C9sgz/8EcW/znsC2joooOK2Ae89wwEZL3FzwO5f8k/RnDf4XDw0MSKqFyjvktES3a8ln
         iXpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591145; x=1799195945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJyufhieyHD1BSAFJHHZH0XXh3aeuGC84kYPmGmaUjI=;
        b=1IJVUPeWm95SXxD/cLti6I8mNXK9Y1dVxhJU+aTwwQQtyci8DOIXqSMouY8UxOOfGI
         m5KfV7RqRx7IXMD3gPFxaFzJx1sKN+hwXwR+pnIF516V/v856er9DLLrE1G4ClS0W88K
         6LgIATpRkBxktQSYTc7GCITn/YfdkFmujLczFoUEz6IVjSFnEvA5aHlV65RABRG1mPBk
         /4580Ucm97UvmOgGvFstLfys4Rq6gvWgpPltWo63Rtg1gKtZXvvtr1UVJAgw3SH7TKBq
         s16GeO8cM6N8jJz1tNzmd+LEhVfynLrF4GMq4NiVXU7M9W8dB9bZwSIshqny45TXrZzD
         iszQ==
X-Forwarded-Encrypted: i=1; AL+hErFLV7JYzX4y49L82cvKp8BqTaFduhofh2iGqr2TB5Ut3RC1Z1Q+WSjVI+sPDsk524I+21Hf8Lpjjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK9Nm5/kZ6tMgGQFUq8BrHgQIKExRAolMq/e7mdxe845D9d4Qv
	9w3MZCotDcXevHFBhDxxLFfSeCX5+fVzjaDFYRGCtcbDVyquGAj2C0g/SFFwkH7NioI=
X-Gm-Gg: AZFdTZeweUfKd1phFDcOLBfcJ7775DZIcJ6gWN1jIA21LlVqd9GLF29FVfZLIALjpHX
	tBxlC5aa/ZGZKvAuIWdMvogBszy8OaZEwjVwhBOAKXbh0Xd1PcNk2PnMmhNzhQ5MdUILKcge8G/
	3OB9nxbLVUgFtOYjp+e3h4qtmLK0pXIzF5hs0GSw6BUhT074FXuDvdWRAA25no+ILjtyeVd4cvU
	NCfv4PbRPrv2oTC4lv3l3yDhJmRv4C86i908WBwX0aISk9EPsCwHKoibPBYXDbzObsRclO9hbhW
	PETN6RLHtBTMXmPkAVaBavg/ntJ2vYnjEV3/M/tejJHThsbMxgIdtKXha5DfCORHtldaE8Lp/Oq
	ty3zzFZH4k9JttqOJJ3I0zUXNBLp4G91TAWCPD+XPbTJVTE9MSNfOi9HiXaZCR+Fm7huyk0KSgH
	OomjrND9V8jBff4y86NL1jMD5wWYFc/y41DfvfZfR4h0B8suJydpca/GXuz90jN7FbDSyOZb7Jp
	iU60AKxfd9s3IrySdv4MqIRCx8wVQJ+qGtu8Kj+e/e5zEYi/Vod/3bPBUWhG/9Mn1ieyUGD2xwe
	PphXTvoMJ8PG3YoThZAd4r8v8SseC7E+F06R87W8/o5OLYFhVGVZCds66sQnfDFhVqx4Skz9/Y1
	+pkP5a3bVyY8M9ORv1luqXraDsd7hKSKYBN9oS6JXQGHWarSQ53yCxsVHIv28XfaJSjMs1+7u
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr37756628eec.8.1798591145484;
        Tue, 29 Dec 2026 16:39:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm54273412eec.2.2026.12.29.16.39.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:39:04 -0800 (PST)
Message-ID: <826392d9-4177-42aa-a69f-66f4ad815656@kernel.dk>
Date: Tue, 29 Dec 2026 17:39:04 -0700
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
Subject: Re: [PATCH 2/2] io_uring: start a linked timeout when its request is
 queued for io-wq
To: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
 Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
References: <20261230002112.556973-1-arsenova@a7snv.com>
 <20261230002112.556973-3-arsenova@a7snv.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261230002112.556973-3-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 5:21 PM, Yun Wang wrote:
> Assisted-by: Claude:claude-opus-5-6

And drop these. It's already clear that an LLM did all the work, we
don't need specifics.

-- 
Jens Axboe
