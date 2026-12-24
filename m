Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072789;
	b=KIg4VXklfCxNP1smDM/N7Z+VI6vWS6AN8hFtxH//xXD2ThC2fWOT6StfuntMFGoi55eA
	 JEdCLl/mgdnE/d6vi6MtG3VKaf9+LSEyhcGFFH41rluWp5U40MhXRnI/83TLVd9RNCibP
	 ETRcLecTz3TdCURTH4wiUOC51X+rO6YBXpdjHYWRJrqHNVpdubNkEd6OwzFIZpjdyaJ8O
	 eV9pdngkdrdhSsCsuz8dplL+uGYaSXy21912tMujJbSBmnkvjB0cG3owWqLHcWY/cZjxn
	 qK2i7wTHvbpyGC2n/9ryn1fJ4XMm8aC95utkwYSwIz5DxGXfe7m6R3YeB4uugZ5sGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
	b=idBS2HzKCEpgiTDJBfPx861NOf4lZWMmTPKUTRv6zIcEkgUS5PfOZ/PEkuIqUBRaUBT8
	 TYTGP3Xse5fhvoa6uh57mNbRQtjHaqNhe94JCbsqqIhFnvaJK/hKGwGd9QcHcIgjmcesa
	 EqX+wog/1FgOUAOLGHchsFw1N2Oa1Ay4p1S64hrW+vYizXDcZVVqswbJmMsjW7BD0xITw
	 OkCiS9NOoD7KB+e3R0ks3+tzL0UC604+eoA6S742rCkKGZ6lt6JCyWfoE2aiZfQexjcLb
	 P0gXXqaPzc2G9yHcn/+fz3505y2lvqY/0/WBvFyT8WMmy8SDy+2oJPHLqJn/Q1x6Vzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="eI/fEw+u";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1380C606A31A
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 00:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1380C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eI/fEw+u
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2289810eec.0
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 16:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798072787; x=1798677587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
        b=eI/fEw+uSxUkoCoofTNHf0OV9Ya4d5hdmuW5OEC/2DmWXyw1thCmdozCzhCFgXawOG
         5+v55C5JmrRuiecCwBS/5G8a+Vyo0a3QEoovjPj2yYSWsCCAphUnSo/RZLluBKugekM0
         eg4PHTIMGQ78lqaLF7mLMj3M9FWYSV8q+25EStf/iIlFforprNr79PbzISxi5XfPfdEf
         ijEbTfncj2ODY6pzfnAmj1szR2VgZCpxnRlPAzUitBae1Vmi9WEwTMmiTOzCyMYWynST
         EOwT4s9QTaTycuZk6kyQfKCY45rMT2z5rNrZhnh+ZhJWHQNRN2t90ck4astlQTZAGUNk
         EbEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072787; x=1798677587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
        b=wTmq+7a8iuxbaj9Lxnw3W2qWuKRkY58TCHwnpp7IHALUpn4TM8nTTqUAlSWi6ybS5b
         aMr8iz3N/X1oR1eUClASCtXyAA1wu4cFaitOF9cs9Tl95hjlHgoSn2sqvceRKPriAOZo
         /IX3Cf0dNZj9yJvmmm0kPPMAHjNQmfK0w+V513nD6tqcfCdaSoPisxu7V9XdYB5D2EJ/
         AQR4ij3HsIhJNgehGUAflyobX8SY0PyFZ2byClYl4JwWK6YHK57JgZowvyHwFJ3Jdk+Y
         Gy7NuxTmRBgaWBuip6cKHzSmRvSCG8vhklu92YvwRG0pdLJgK5fiDBZYexOmquk7ejKU
         cu3g==
X-Forwarded-Encrypted: i=1; AL+hErGUaYp3Cxcnk3v85dDa6iBhULQOTWjvtzq3AswNVhhMSHfgHDHWuNGk/A2CxdgZH6LM8sC7CW61Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEX5zBDKZN1hX8AO5RzdGpjDlfWpjCkxhsZNSQl4Sk1bI+c0rBf
	QGPBaGXsi8lm7NzHDobjbDoCBzluxJhhtU1wlqD6B/H0snu1QJ4yz7ZR3LYfuAPOcMs=
X-Gm-Gg: AZFdTZc2XfYmBSGBP5H+h3aZV/La2fmeSgkK1hSFKlimm2Plk9ssA0FNw3bh0oqvg47
	L9ePxQOEJ9Qjtnd9DbAccwD2sWdcMBGKqjpV9Pt86+7VSBKGiGzitihzD33Xwkx1su3KN/9t3eb
	xWNxezZ3Xv+QDtmjgphCTM7crMs6EIRcwV9xv3jm1TmDW7D7LwV7zflgs+RaVPG7lxGj7TA/o2W
	7d0XNT5ltPwSNQC3FN9IUdIQVDhdXLBI3dHkulbmmyogHlJf2bsKRPLcrOovG5jff1yEHu27jCu
	/fY0Gt749MWv4l1+uUHc5dN5OypPye6ohPR+Qm1NiSD1Pp6zyacZkCY9cKAYTg1QKLKg7EdOxzf
	GE4bWLVyv6fWGhz3LNeSqVgSb2TjvW1eRvKL+4qR0gg40GrjQ2r8QHED0Ou0CUcoTp9zKkKaHqZ
	guZ8xPMXt3qHG0jzSzJ2y8Yg62Xk7n312Tyflkom+whi0RUL8pyUXzc1vqNKryzwyzq5U8Zonh1
	kY3Tghwn0o5Sm0VzivlYuZXscNoGx3CLXuQaX5X4FX+g6bdP2rsQsDPS+A/kTnAyAtk5lNfvvQC
	WwYsw6TFiuaVmHa6Uosb+cQ9WGELu60xUGxXoeVruZ4DIfXeF5UMjxjM8EH839qTXNspi2uk6rm
	YWJe4sqc1doeGOyR8pVmAEBd+mIZEoSTyddtpuMdlM05CBpRFwnF/vxWNoWKUi3syTv7e00aT
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr10933392eec.11.1798072787064;
        Wed, 23 Dec 2026 16:39:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm46332278eec.14.2026.12.23.16.39.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:39:46 -0800 (PST)
Message-ID: <61006c59-4012-4272-a71e-be64d401c3d5@kernel.dk>
Date: Wed, 23 Dec 2026 17:39:45 -0700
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
Subject: Re: [syzbot] [io-uring?] WARNING in io_sq_thread_stop (2)
To: syzbot <syzbot+d8744aae9bc6488aa7a9@syzkaller.appspotmail.com>,
 io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com
References: <6b2c5a4e.730ae3bf.1c51ce.0036.GAE@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b2c5a4e.730ae3bf.1c51ce.0036.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 4:33 PM, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:

This is ancient.

#syz fix: io_uring/sqpoll: don't set IO_SQ_THREAD_SHOULD_STOP on thread exit

-- 
Jens Axboe

