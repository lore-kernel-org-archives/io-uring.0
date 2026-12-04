Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422652;
	b=5SqLYumW74GYBxU5y9z9BTBps+9JgL+1Jl5NbMNCXn187lreeb3a4Lg/aMNYbKayrneE
	 qeGfoBvAm/RUWNqfeTS9FqGHFEFg3MI50+UaEX/Evu6umuKAp+qFM8U6iOcmZSgQLpMRw
	 usDE/oPEO+4MVQ+0zo3EKHI1LpeK6Qh9xWYyaPcHdI07SRweMYZtcYYAvpD54MBxwYuSk
	 tWKGL0hXVoBitGEyR8x2XKcTCupoPlrPir9uMzFl/39M5oPjJcmG7AQ3Ves2yw51wcotE
	 C7Rt8eY6OAqDO2Zx/4tdgWWVBA5scrjm0nd3bMeL5u0fTyjdnRhuB9WyVy5pIpulEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
	b=HHGzYgZzAEpnEJPjJjSNK6gAW9l09ueZYPoPkN6En6Ys2MbJJGIKeWx42oAsWNth0jEA
	 6lnXQIUek0dddUeVOuC7fjKBH1cIQTFK+PIkjwHlraQInTo916XntOVlDbX2ENM/CM1+s
	 3/vwLcxMYCCxSmINhWzGxK+B2B2fWKVQRWdmuNpJDMK1k9XOziF1Irnq71hzYKF/QdB/0
	 LBRSRQMqQjrwhFq/9VTqc9iGeFLDwR9hRjFawjaoG/RPyzcLgjlnWb52hHPn6Xxq3jsbL
	 SoC5VmhRiP5kJvgEGNvo7rgO47/32RjgKYQ+SWYk9A2kfv4iCS82M+Z7oqEwjoP13GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HmJGfbNe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D07606A322
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 22:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HmJGfbNe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2356191eec.1
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 14:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796422651; x=1797027451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
        b=HmJGfbNeboSRWbhM/S/9kVKysr/ChNOhdOKjIhNFdeYJXh0i6L+H3gwmdkol6qG1bj
         VSFzPZ6Dq0nGiclHiDoGnqWudJUDmuwyPBw2/3wQA9UuUgZl1wjU4PDSE+CacrK30JQE
         7ThIK8PeaQF4/56NeGcvh60JxV6cEXapapUbksO8+P4wEPYQMmB27ktD4oENPkzF8iNa
         GEndG++QaRfkJdDkhIVc4CZf+OKEWxqctbiUlOxcYdLP8MpTzWYCTjlkmHmx+gDFEI1g
         u1PIo2jjyyL7OWYEmxwV8820jpMUoyaF76dOcky85rSZki0iBo5b2EEmRWo0NRkjgGDY
         cosg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422651; x=1797027451;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZ5Kl8OEhpL8jVxTG4GPfuZhI5zoOpOIZvg/zGwkCqw=;
        b=qKPZwjRitsjMEbnFQP7Us8Tipv4X/nOgm1WSOwDdbBoOgFIHUe5SruE1NzvbHXdzfJ
         PfrTfj8AakFBf4IEwnlb1ZtfzESHwwrsVCQ413YomznHYQVevZBWGJ+Nxf1uNhCezBzu
         OsFNBJEI77wzhZWua7lO911AxeMvUtYKC5+2eafJd3+oeuKf1vPjwx4LNkQo8WwsVKqw
         oRcowpDU1JBWvBMPefMTwomnUQXRUWFM3uns1OSlnIZcxhwHtmVpajKWaCNk+litJWrH
         eT8oEM5nMV6teMvnL+D3Kgk3WQ5+NODJvF4nuNk+ByNIvrjs+8zIRKTEeVY+MtglKFAr
         Emng==
X-Gm-Message-State: AB4q+uFyxh/Lvd0yf9fp9qMT1Vwt1ITrMO4p8mzd5PamLDZZtI/5hqnY
	RKQE8uE2Z8pH0e1bUmm7gfTZm3YY3IFX92YZPYB6G+YVWAM53kSU0Hi+9rujPchGqUD4UZinn72
	mizcluyA=
X-Gm-Gg: AZFdTZdjtnNbce2r+OSg5H+PEosnRGNrqp2wOLSg6IDCgyMQV1Mn0eQ5yV8vs0uIzfl
	d7Iac38NcGiioqZ2eDyQO6bTqRMDFvD7lJk+sfL+5ZHzkPE15w7cAHUYRTkt9O+S8l/SBnQ3Za+
	j33WphhXKrShppcc41+lfMiwLw6jHsLnm90ricnWUIXondmj8Tez4TWw2LNxxw3908Su4OvDNKZ
	/7KuJV3OhrdZ+wgCWnwL9+E3GBZpgIzKzGLxfOi91ey1hMPbsQZl16bytWu+cyheGRL1D6oLDP6
	bPROzoM4lWXyuDnWsdkRUFWy5ZCAV4WWBw+8QQPaC9XOo+zYNckV10yyOeHZSJej8vj/zT3Rj44
	2dSaEexGSXl7p/RTXpGnlObAxmjhshr1GLLR21j4RtTPD9khMgngE9AuoE/WhepAihvYIWuwDnI
	B9xjTomnCRTxc3hbn4r2Jw7zyOuDZ5qr1Q381d8Lv7/joBAFxmoW8cTUwjlXQ3NuHDLY5aCHCpe
	uP3sqx7RzyM5YzhEO2kQkB9p9JAFXKAheps1Ep+4yFuC+SYUqEOgJTwKiYFO5Zgfd5Hw+J5pj4r
	G3XX8m1hIvvB2mttPX+JflaaOCr9NGU50LB0hsT1F1pXaaAZaUM+9qfAtqG/Pxz2WfzcNr+Als0
	0owGgWtVxSpRFBowwgTaRTg6iOO2tg4t6Jwglnp94fZV7W/YU
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr4606263eec.21.1796422651044;
        Fri, 04 Dec 2026 14:17:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm10933749eec.13.2026.12.04.14.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:17:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>
Cc: netdev@vger.kernel.org
In-Reply-To: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
Message-Id: <179642265020.177269.17391335634661435645.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:17:30 -0700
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


On Thu, 03 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
> dma-bufs follow different synchronisation rules comparing to normal
> memory, the user accessing it must use proper API like
> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
> dma_sync_*() family of helpers.

Applied, thanks!

[1/1] io_uring/zcrx: don't sync dma-bufs
      commit: 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb

Best regards,
-- 
Jens Axboe



