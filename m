Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379273;
	b=dDBsAcxpJo9rwpMZ9FdZVuvyPDo85MgP9MAOnBCBjEWHoQOXAyJzTNxbffW8IB6WDBSP
	 XZyBzM/dmgI0CJjs1SNUQ6E9ak95OJ+H5qglsjwmDax2hikMB3jO7qMOGUH/FWP3n0Syl
	 ai46lSKZplot+cAwvN5Dpi0P4oUGukzh+/x7dPheFJdfhFlhktN/iluhTKhoCSPUn849F
	 Nm1tBOMFF1ruRRJgeH+ek6rrB/VZaqqLgbaSxPlkBUd/nO3MN1DNykCn2GcdcDBS0qtwT
	 ZCtfRkgFJrfep/XGJJwSsNgnyIoHXA5N2RuNf1unAy3PsQfrZj7vcEZSkkwnCBsX9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
	b=RZmLIOctt4+kfz1B1AAJUxE8xe6nZG1th/UNWw2Iv3QVJ6ezydWfFFexbV8QrF02wz2G
	 i9rDsypy+gmZejwu5KKbMAT8EwUOg3P2TWDAM+s5aTn3rH4fZ6T74owBIyqqVFEmfrt1c
	 3s16nQFbyCDqgZehOORDt+gLcjEKD0LaJ26XXMbp66ANJz5K/8scfiAr4cjOFE8DsUoH7
	 gtdf5l5FY5OnlboSyTZEQiIsVGctpCHesA+dTP0HLYQV0Cur+hFoxM6eF5oG5F8RhkF9e
	 Pepmcxj3WxoHWg2StBZlo35FUTtH5NxDVDxsXf5kLJAbbpUX2r+q7KUCsUlMR6udBgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2y4xO4L;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30A4606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2y4xO4L
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387609bc451so1636612eec.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379272; x=1797984072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
        b=v2y4xO4LNcKD1w/0bmx6elYejg0WYMiao2ifC+FkeYRTFsSVOgTfctoQJ31djWEEsl
         b72ohxysuv3Sa1B7bLTFx42SmGT4xkGsWurgrRd7H3cSThu/LCJdsSSFg/iaxV5PT05J
         bVUbDojFjQml9EjzRHmQRYQl0FX2Svjhqus+Tobb5+KPfDsSmNuRclKz5DoEUeADDNzX
         AFrqOaT4z+jhazliqd7JeUPBZcnnObRfQkQTr/Ne4JdHLhE0JS7xAp3D3bwbuIbE4E7/
         nheemacDea5iIMG0NLPSp98gIXN9S/IribF0PPzSdBYd4AkJnBJIMAFaWFKtSS+bmUQD
         QkYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379272; x=1797984072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ0uJG7u+sCae3y9pahZDcvwtVxgYT1N9s1sEX1Cz1o=;
        b=M6OFdKnVUfou5gGkq/Lnh0mhj4Nt7I6aIEczwSyRbz8JPn8LkhFEEg0jtbVsRpKRD5
         aA2I9b6XdBdjKQSyNPmpGy1aXUmTW6qz38jPPnNu3hYXrCW2+fcqhcTYbThApMfS87e3
         MUJ8acQnxOTs4PS8YgicoeKdU84FQbWBv6xsVnWm0W+IXjahCLUifVIZnRg/EByXLtWt
         w1BIkJgcJ7ThAL9P753vfMn+XHp2v2B/rn4mMOr/zEANBDKQFxQaY6gm83moyArgAiet
         SX85uu1WvIDf20ZKzruiZ020LKzA20uUsJ1gnrRWs6G0Fw9I8ZPXb/Mmd+7ucYPM++7M
         4E7g==
X-Forwarded-Encrypted: i=1; AL+hErELV1q60+chhCNxLuLT5OF/Vxq5vKe4cK/7kCCVrWPBNc9wUk9g59xn08eHIgkqWGPlOZtuWEi5bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXROYgFJQWVeTo6Kh6mcKz/7Of27CnjEwHhDr2AOq1X51Qdc0g
	wbVsrfokJNZvmf3XYGsKdRFEe1+wfw8x0INTik/VqUl3t66RIciQv9MDR0lA1nQa
X-Gm-Gg: AZFdTZcaB+KYHgwBLURIQTSK4RAGccaUc9cjS0gXPz3Re+jCUG83Hr5/3xafgsl4z5Q
	gulfg4vnwdwfcZyjoMzYoaFY+zkwdTx6t4frOmo8hP4y8NkO8R5eIIOGQPz8D+P3zJaj8ER0yOq
	CPKLSV3U5MphsNiHm/uVHI90G+QWmaDd8kl2zLfwhVF8JA/ogtgjXvUr0gDFawETY3uWu0QmLP0
	NV8SwtvBz6FSjHedVLI+F3EGmwO6Mkf7IQjFZa1rJyPM65ji66KiK9TfKutiNhFlLYX7VNc2GQ3
	VePO3ilrPTtDcwzsvqWwYX9kh3EAWievs/BC3MAf3fJ1a0ZjRCwbD8/YwWtyDN9DUKtIHYDI1BV
	u4G0xKy+DvQqOMz95SLBNlBzgoU7l5tYFljN0Zg/9H9OVZ8y5dpojEM/DtmeNhJSlY5pKHwpRpA
	9IHnL2xjv7+CgG+xk6S5467tMH1NAW4DyFirTIO1gzowlOtGm/QWTOnX41GiI/xUUHzGV2dgGyD
	QBmRBeSXuomDmomA76bphEtYp5W0NrvHvNrdvV+1IiYdh6Xcl1wIfT8Ic+DEsxnF+i4KaKgVOSY
	/X/0SLDUZTAYPfCr4VICIlptfogAOaet2I7mUe/fot5vnQBC/TAcssRB+uTYs5hytNkeB4y+3A+
	IrFf3ywdCYvE6WDwvOrMvMPy1zHZLHA3+aZmdK/o5N9JiHSA6K7rUa8JLcbix4unfZntuAMLR/C
	4rAF8lekEUVsnZO7lkLCMWIDlg4/DuT/uj9+tJJpQZI2wvXg6ayDVkNbJjj85ldcCm8XYVRaXeO
	cLQwA6q6pTg6iRZdsRqy9tIDbMaIVUmHO37OrGPMOF4TV24lYS+jBAgKIXeRWSuQc3ShXNqoNbI
	p2VLO45Xj3GxHauO3K6cavjNy5alQg==
X-Received: by 2002:a05:693c:2291:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38a5792fa11mr255387eec.16.1797379271661;
        Tue, 15 Dec 2026 16:01:11 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm7540397eec.20.2026.12.15.16.01.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:10 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	linux-api@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:08 -0800
Message-ID: <20261216000108.77473-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <abc43736-7d14-4f9f-8463-e388ff4a5aba@kernel.dk>
References: <20261127212001.18516-4-miolini@gmail.com> <abc43736-7d14-4f9f-8463-e388ff4a5aba@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Since 1/2 now has a clockid per wait, could a relative wait simply
> use CLOCK_MONOTONIC when the ring clock is CLOCK_TAI, the way
> hrtimers move relative CLOCK_REALTIME timers to CLOCK_MONOTONIC? An
> absolute TAI wait combined with min_wait would still have its
> min_wait part on the TAI base.

Yes, falling back to CLOCK_MONOTONIC for relative waits when the ring
clock is CLOCK_TAI avoids wall-clock step sensitivity while keeping
IORING_ENTER_ABS_TIMER waits (and their min_wait) on CLOCK_TAI.

Sent v2 with that change in 2/2 and the Fixes: tag in 1/2.

Thanks,
Artem
