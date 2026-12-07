Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663588;
	b=x6ciKLmYoTwpRpTh6TSWRlFNzUBJSWhVCDBfDHgkzHIro9jChkvb396KSiwx9fvHSfqR
	 Ta/7vxkTKayHTFUWd4vPm1FI6cz/vqojy6F0MUwXeQcc4eB1Lv6viVq8k/vXhi1W4DWp6
	 PJ26qZh6/BEf9qK5KWEH9tRbWX8l+GlKplQUfA7AOomdV6N3AZiDfnXsoEzZb1Kf2J3+J
	 kZ8taUML+IV4Au92fILgALCfcH9zci8i39LkLoNj0mH4WU1eDqIfIUoOq/vfp9uvEnMZT
	 sVrQWZTlf9O2l6YkQxP8ZynNuwghHTqH5Q/u+9vZbGaCUoL61xffR3W7HDVTG+9ZWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=bnqVTN6BU3K0C5uhRinof0QyZE198zi0coR3CE3HiVM=;
	b=lMA5PQsKu9veHdAYIGG7jzWVxmB61f4bm8FqY1gzzd9r8o+6Ddc4yTM5lZnyttZoFMMS
	 pbQ40ai7rJ2ONB/BCZcjtv1zTP/eJs/rllJN3ED2f8m6HinQYYkJ3P4P//Y5KBvKNnARU
	 Pc/Euyh5k8Dl5Y5NDyP4ldSuVoNNjePu6IIfuZqeTvUzK0KpT8UOeTHM9VykfSFp6vq5d
	 ViFPxiTS+2waCyUsgcL3yggFEeNBEgDWpI5yDlnncoP1+nNazMC1Op93LOh5g9MKz8IdT
	 5u1t5uIH7YF8Om84BpVTsKwGHR/GFkDetyGFBuEFem0iNvhwGrxlsB3uVuuZ90Sp8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XX0u5+Dw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC25606A31F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XX0u5+Dw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7916590eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796663587; x=1797268387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnqVTN6BU3K0C5uhRinof0QyZE198zi0coR3CE3HiVM=;
        b=XX0u5+DwG4YijnNha5+Jf/oE+6zzYSAY5iPsaASJDi3Or1tuu45OKtdRE/qW1BXLdN
         joUyBmIUflr3qB6KHBZ8fPfGrcIokOWEUI9y5ABKneV+CuumTFr04490jEx3zN9RlArZ
         jOp3gRyt/dH33KqVRZ9iBIKiWV2lqMxumpQxUL3zJ93Uyv2LpRyrnDQxVL5YuGunZeT2
         BgvP9fOu9d9lj4/I99wH90LsJOv5AY4pf8f8OYqvHaXnvSltcKSBXJI0uz/3P0N1ZJrx
         LZHGOb0zYxUVVt3k1X9AXBYmnj+NUGHarpJPZhMLWZG1HcqUgIP28mK+gUhBo27XrpAM
         RQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663587; x=1797268387;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnqVTN6BU3K0C5uhRinof0QyZE198zi0coR3CE3HiVM=;
        b=HHuY1VEDvlm8Tf5FpF/T7EDazqUVXPr+oDr5rcff2AM+WlvSP0LA53KIhx1yJJ/WfU
         AHx6fHptq9rj5aBfuVu5fCYgVMGrzcqzSGyRN9eZIlJ6JLjWoOCmUuMO/n0vrQdZcURJ
         n40i77lK5Zfzejcb0I8BGDZeYZ88U4BgRdWMKsUY8R5RlBySLY3/qGvG3aLHravtdnkS
         fxchlBjMJur/1gN70//NZv9sEhr75wAuncJRY9m5lYR0BvEG5TZ6aDzeAqyYFpDfxQOE
         cducQcgx7SZEiZSuJGihIbx3+Bl17fybaTolnYFHb2l+lH1b8E7+7ZqcitQLkILUmCbJ
         rTnQ==
X-Gm-Message-State: AB4q+uF/VCCbH7kz9ObPMM6STD33ySdkfouk+ymuYbDt0g4yGn5UJZ9O
	PAuyh442FDLknPLY3Z9iR3YWsiwBwlN/Cru6NLX8+yaz//2D6iATv6eagTL0McFcnVg=
X-Gm-Gg: AZFdTZeMDT2vVzM8i9/27NE1XcOzH71lZOeyz3g1bVko8RREPHYZrXzogblZ5x5zNP6
	vAus+no97mt7HhPTvdegwDgWEt8mSjA2SSlQseSjNkbwPjKp5zmFF57TPX8LDEHNY8nZSe0yhuV
	krRezSH7Ios0iwExp2g4eKW8OrSJwKZV5NTfOCJKZVwtEel/IGMX6lYU7uKBInHyniuL7UNuSsd
	1Br08/k2wmv6CWFGBHiUWEa4JE4GpKRrt0hXI2qm0uXFkmVAQDsK1fmGSqNygS0B6vyZy0RIWdd
	Kuma5GJ2YPOSYfbfs48kQYvDf9BsSkJpKb8US43GlGrDCDIq1Mal/EP+BTe0Wrnef5vC4JwcMgC
	g+RnKtY0Jc7xBjXIerSrJ7NgZapZApNKWMFTDcN52JP1dK6IrSYA9sLSWbExWeomqi8BYE3N9UZ
	0nX0Cdg2kb/QtQ9izNf5MJMnf3YZmQNaVGO35vMEYweajdlOpAdHb3O4tPSRrMrXVkmSOARXsFg
	iX+fTC+RKH5qT3kX1HEmlUkcG6ceujP1QfzJO/tTVPPcrHzIeKA+fkpbxiv15DgwSKSsD+mDdg0
	5z/YHc7zR1LCUnZBDm6xJNj8rR37LyeJkM9ZQWxEH39xzPNsTQ9llhhu7DHT7lY3Jn3eQ/0Lo4A
	yLh6ML54rQgSoY0CvcKs4s7A+DWf3z0hYj5pqWXNv5omN/Gq2uw==
X-Received: by 2002:a05:7300:d704:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38752105afbmr17133138eec.17.1796663587093;
        Mon, 07 Dec 2026 09:13:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm45783202eec.4.2026.12.07.09.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tristan Tamanji-Stein <tristan.engr@gmail.com>
Cc: io-uring@vger.kernel.org, 
 syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com, 
 syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
In-Reply-To: <20261207062617.215410-1-tristan.engr@gmail.com>
References: <20261207062617.215410-1-tristan.engr@gmail.com>
Subject: Re: [PATCH v2] io_uring: annotate remaining racy ctx->int_flags
 reads
Message-Id: <179666358647.16275.2399975796886854015.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:13:06 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 06:26:13 +0000, Tristan Tamanji-Stein wrote:
> KCSAN reports races between submission-side updates of the drain
> bits in ->int_flags, done under ->uring_lock, and lockless reads of
> other ->int_flags bits from io-wq completions and io_uring_enter().
> 
> As noted in commit 8c557449199e ("io_uring: mark known and harmless racy
> ctx->int_flags uses"), these races are harmless. Annotate the
> remaining lockless reads with data_race() as well.
> 
> [...]

Applied, thanks!

[1/1] io_uring: annotate remaining racy ctx->int_flags reads
      commit: c9401dde0b5e6eb1d9730a79553a81e811fba03e

Best regards,
-- 
Jens Axboe



