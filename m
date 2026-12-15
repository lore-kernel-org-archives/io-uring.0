Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358960;
	b=Iowe/L8bK0eznMjqfPXedCwe8Jn6amzAE7T+MhufFzp6xbmCqlS30e+gcekCkSpyO1iw
	 Mh4cGRhbRgEg3rhNJmh54DQfSQalOYT5vCkDtmaIetSKmVher/84EASVeiLNHcRjKYpPm
	 5GduK7bPmPZhVEuc7bNG73I0zhIGlAml6WS6gRBAlumpwqDNRn15mby1X41L2IMYbvl4K
	 /qNhW43Grmhv1jQuoDdLN6SxlKABHWh6ZxSUIzn0BAs6QcVIaYdbFMEGmTRCH53tfh45T
	 aSO0gimXHSdMwMioBtef7VfvfpU4iFcp3KRjz43Hd5Hzl6gBJbk6xouileVxNGh07Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
	b=WQBBJir2ou7nvSR9L5wwvpKxGdEvTNu3Fv0fUIqyOekk1YjxMrDyBVOOcNTCz7ZVjyI1
	 c9V1y2tNRTd/D5A7KmyJvdhkbmUuvYdNL988fEXvb+w2GaTFqqOrgmXZeiXypAiQHiCXW
	 Ef1KjKq5WQeCd7nwTE9Bk2H25lb9MWP5JwD1X5cnncNO2C/1wzP4bJJrurIVlapGPg/im
	 0LjIgl2iF6CeKUxXcs/6+D2QJkfcAPbOfM/vsp4MjZlToQRU0ugWtRX9tmg9DQENkYSyG
	 I5jUsiD1h2rcnYt43rVWYM7zR4sSslqqjBH9lufjW0NveRbZQafxrxDVi6/pgc9QvWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5712606A321
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5712606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71aea92f666so714408eaf.2
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 10:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358958; x=1797963758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=YmBZQ7xkPCSh6lxelWloQ1iwUGz+CVMrdNZ8XuZ7DYyfIabHU+s5YRNEjJoLvY+Qcp
         jt/AAu1cvibODg6KRALX/DUFqt7HEqJEmueV2/xCnoHo9vxE0mbfNoZwObNhnkTgjIX0
         ENxRQ8AruwogdozEmY/7WvaPGL1Xwdr42oXXpeCspfkSQ+fDlruAeJl2rgjzgB9GXkW6
         PB0k9B8yXQhyOA5oBHFfKLdKHfjTjVW3D9+nGBBNoWyaIAmtsU9wwC527x/g54NHUpDo
         NN0yNH9E49xLl2Zjd8ngTLmlruMpFLQJKUlV8i6G10nDamND61cCDIWI9+GsJLiGDNRV
         UAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358958; x=1797963758;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=vlmc1faf1SCcM02WRNyo07yYoFbdEebvb4Ii21Q7st5p4fS925aoczFHEo860SKYmF
         kaf/Oa6tNSTEp2rUQ5asCFJeKRQLAZR0Z/YutU3NoDauGgAUYAOZ5xzwjfNhmT7aJeVZ
         OmZfBoDQsYZ1lpYRjGVoAVb62NflChrSsrSa8gw9zZGrwHlim6dI6xGN5uNWucwbH8Vu
         b1Vu2qf3zw3kY3WJVPCCDAYYpVEazlGv9nflf8zYeV0CxFk6r5G2EjJsC5HbtoJY0pz+
         IvG9Jt2IHbvLeRFre5qeFkynUTT+MxmDhDOCXRw2DL6zzQ+QczVyP1baaUH90ehgwczJ
         eTzg==
X-Gm-Message-State: AB4q+uGB4+ZFLBsp1MXPkr5FfLhOR43rmowxFbnV/HwjVYKkAkTPNSFl
	utdSrtp26xcAfdYocyExrF6Kk2knTQgTKWHQOD05C1y2qoxD3AvgdfGK6EF3nL9k8UQ=
X-Gm-Gg: AZFdTZcnTlrJYIgcq/XygcNsXLAiRdotcN6QWLB6+c0V/cB4NupXyfob9q7GGm67kYO
	0xhv4jTSG4hfBw5JrFNMxd19MgcUosb8u9tJwFb0gHEwiUNYgE/zFo1nrxCdFc0P0Ztgcw12IGy
	bjqlJzi2XuA1XBXU1el5aPFvkvdqQ32f83wMeVDpRgIVei9mCl6w5M9RQ8zSSu9FqzoJFS7W8Vx
	LIr0eHdaMz4BJEHugy0A8CLj8Ppo9sKEIhqq46QA6ap08uWIRWT+CD5kb7puB/QhbpFc04bxiZo
	qbSRCOAe12GMV0cMmJkuT/N7aLI6LPMlkgGQZIPbagkjOhgCH7YeRGegjXpH0kexIO9zp5u46F0
	+nzBgbcRf1ezo/mB4OnaT6b9MS5joKCG7huFpSnYQl9622ZjCnSQ97dyNK9UyyW+CtE+fIYYamN
	syCeE/3nPxpsZW5NosLtrB+2e6/qO1RoOovKW7YnhLyfAPC4O1r/qSUhEURbbH3BKpWX9qtM/B7
	nDhvGZWKY4TfHkLh37mqASfP6Hss8TGK/xKM6wfUawDJZZAC8oDJpM7d2odZEwHe/z48oGQ5mov
	8XkyLRnsfYh2Hu+GDakcsKONeewQv96PbN6aLll6FpNbTfNG02uDgGk7U/qgR+DAIVtgHxMOLEj
	it5WVyYEHDtUFzSePDT0u4a3BYqeYOUemv37jixGy9bKBaiw=
X-Received: by 2002:a05:6820:994:b0:71b:d03a:10c5 with SMTP id 006d021491bc7-71c623f5850mr10537289eaf.56.1797358958510;
        Tue, 15 Dec 2026 10:22:38 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2694094a34.24.2026.12.15.10.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
References: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv per
 invocation
Message-Id: <179735895736.100950.10263337455274209007.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:22:37 -0700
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


On Mon, 07 Dec 2026 06:36:59 +0000, Hang Zhengyang wrote:
> A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
> per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
> requeue the request once the cap is reached. Without bundles, the
> request keeps retrying while the socket has data, up to
> MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
> four TCP sockets with data queued, each socket gets 33792 bytes in a
> row before the next one gets any.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv per invocation
      commit: 0e4a3a67f86447fe52836c36ed3f5917f81a1780

Best regards,
-- 
Jens Axboe



