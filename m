Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636858;
	b=b7AqWP4DcB231VbDsQHtQ7OPWoZFWxH/cGlk7NGkAeH5WDFKCpu5+Ryu1zCGL/8zekQB
	 gugV40ucQkd1J6P7r2dECTBvboxJZd/q4m90OMmOnYpc1l0ioHRBw3h8FP01jXdcC5zSu
	 6MCFPnuB9k2bH2FzpTgOld1sGLF6CaHJXPjzFmo6kykZIoVjKYfFQOkPQdnCBx3elwb9J
	 2MVi6jDXnIaGpA70r6nZRjixfu7xV1woyJD/hP4cHyAiwtSCvrYbs02U56Gxj8cZiUhAo
	 aFf1WuFmafg+wkuq59V6IZXBiudZXSrd534aHEyzSBjsKFZwdI6dkIplZmUSzg/+26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
	b=fdDPHF8KCoenQpwzMF/JIRGMhsRw+h8Qc4cDSdG35bO2+wVZ8ziM/iEiOSAc0ffe35/k
	 csrxWoEWZkp741KCuM+lst1OlqW/khUuKUIoUVBuXGaWEJ3oZlSPWR3kDMdMb7V7Gbpc/
	 htgR7PZgE5O94uFls3ZsEaukibMRXrbxq3ADiXQ/IqW25NsUpMY4xOHAwapSgBLo5iWWt
	 RLCHqDi6Pou2TJ23quVMYc+xIh4qze5DLoMDOzXa3593x8ei2X+dRrD0ASuBtPKsZK2fk
	 RPUcBNaB3LrFcXbb/eCDuHpYGsVmZcvHAvHV7jQdQdqgVS6eHlqBmpLyoBFCeGqOFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lZg7yMz6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077BE606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 13:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lZg7yMz6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so2797298eec.1
        for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 05:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798636856; x=1799241656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
        b=lZg7yMz6Fmt5tepMwkOEi8agvzbXvRxSx6xQf+Fy4SCTaJJOIIy/lOkdCgU6IFAhst
         93+0zchKvY/g5L3uxI6tZPFBi59URx0VsT2CSzIbfqebDoWaqO0q4OE5/GL3F+Cu8D3B
         8/UhhxO0yOfqQteI54bZ1GJJV80HQrXOwf3KrBnICB4SLJ0LPvBLOM81rhRY8Uy2XQvh
         zdLrZNLOZtVbBbyAg0g2FnzWbW/T0L7fbuk6YCuorLjXNDHC006TPNalN8UaAyUKSdpb
         gm8cK2Xu9qxcRuUeC53pjWdthiM/SfjDsi+q+vW2Cyq8/JIGxVp3nCcOW+0yV+VZk17i
         uCBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636856; x=1799241656;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
        b=LRdKbiTwrV/vcm7r1L+a0YDAuY+/5+CimxvzAVpOrLz/3fvdud5E8Fd+TRQcb+Tus6
         eZ7nHJY0lErC1xgUj6VtvF+swmuK9LeRS1TSFFghy/qgApfIlbyp7iZ4VXdibha4EpDc
         FhR4g97HZEHsi8bY86QRwQ4st8hITgP57BtOmXRuxJAhzrnWmnf4IhbWk+Ng6caVJimX
         ld39tgdN90CESfrfo9X8ZpeKxQ9r/f7mihFGTCejGJBiiJdgU42nUS9bkPFE7YzxHswA
         nq+u8bmkQsVylcrazmOLSS/c2GMKnwf1nGzaskAmKJewb4dpvE9A0QkD5HjLwvii1rFU
         Vt6g==
X-Gm-Message-State: AB4q+uESUhcB+IpFutnfybKElW1Cd4pWBs/RIEzBYCO+ZjznGu05zpbH
	Eg1v6oEK9V1ASAJsVFCPTjvktVh6f0yuv7YJ8mijjPYg6w5bo3YpAov2j/Rcnv4Gn3+BE1oHqXn
	PIdGp43w=
X-Gm-Gg: AZFdTZdfZ1yRNMAa6HtodFlF9xWMVlA6oTW2VSs4nl4SJhMc1bL/kJMGspkNgIh3LJc
	GNqRsnSOgL4VuixTucACbLjgzSybUlSVanxIR6cJ1qo6zfnfC2IWy3XRFiaoRowk/6UhdY650xL
	xZFED9JK0TGZ2yWo7JkKYvhAzY9DRQFEXyKo4nwRsy90p8g7K/zWnImz4Jgosok5NxXUebXqgrE
	jxwdBEYxFRQhVj8XqXP+3UC1eyQAmWjUq02QNieTPH346HLdgtyv1aQ54/3rr62p99AK0Ir3McZ
	7bq9/hv4jaCheCdxI5tN1ZAG3DsKYO8XC4OceOvmTGxD5wM88U6o+JS6ijE85jAcutrk+eH2yWm
	BfU6GJB5SOAabupJBSEFgjKpzEZReA5rg1LWW1EDY1GxnA4lRZtD2m4y+dIKy3170m51bL9i//g
	P/WFa9MHFpNxMavyXLGcg5AaZFdF3VObxpY/z+5+nWQpjRVmlITKsV4n+y/hQGHY0LuSPNSlf77
	WIuQ0sIuHa8I6yl2u+gEvTOhB0pTt5Sanc+De8IVY4EnqzVst1P4dVsp1e6PkXQMaqQWnXt+S96
	Sv99g/dMC5+pqgB1yIHHAtaf1U0CDs7hITFB9ITpbXLdT2k9OdlRmDNKpThqb9UmUbT5vav7IP2
	n4Sia/chMU4REs6Dp+qN11cx3rwXia1HG62CjR37ucoAjpPoS1+q3NE7JgZ+A1/xk3tyzivzHrw
	==
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr35913883eec.23.1798636855689;
        Wed, 30 Dec 2026 05:20:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm48472232eec.21.2026.12.30.05.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:20:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: David Zhuang <i@dz.ax>
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229-iouring-waitall-v2-0-5f6509f55e4f@dz.ax>
References: <20261229-iouring-waitall-v2-0-5f6509f55e4f@dz.ax>
Subject: Re: [PATCH v2 0/2] io_uring/net: fix MSG_WAITALL receives with
 MSG_PEEK or MSG_TRUNC
Message-Id: <179863685501.19231.14997103511237822592.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:20:55 -0700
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

On Tue, 29 Dec 2026 23:48:23 -0700, David Zhuang wrote:
> If a MSG_WAITALL receive on a stream socket comes up short, io_uring
> retries it to get the rest. This goes wrong with two other flags:
> 
>  - MSG_PEEK: the retry peeks at the same data again and appends it. The
>    request returns bytes that were never sent. (patch 1)
>  - MSG_TRUNC on TCP, MPTCP and SMC: the retry asks for the full length
>    again. It discards too much data and may never complete. (patch 2)
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      commit: 4c25bd97ff9cfd044e7dfa67f0faa5c667ce84cf
[2/2] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
      commit: eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a

Best regards,
-- 
Jens Axboe



