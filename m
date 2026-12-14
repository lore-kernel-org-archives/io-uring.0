Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277874;
	b=X8gzS4GHGstIAAv7luftYaae6ULQJyHoI264p2EzamWrblnBE84bpWR+dVF/PKO7BENO
	 pV1hfRiJYoIexX3+xoFehbT1bzsN+GsWFubuO0iz8P7Ej4GFKwd2r2CZUArG1JrI1F+DZ
	 uNFjwUgJA3RMMEeU87NRy1SkL4RdY8RQoj3GDKHvs8+zOkc378NY9rkQ2Drc1ZyRkZWW1
	 YIlyo464iOdKNzF49b/bpNokUiz07QhlokfxDeLe0SNcvuo7+ikgHJgR5VgKgq3p2hFaf
	 LSmteh08p1iJ/sj4W0Bc4yZYT/iA0jU2ojd+2HvNuVfZ/e5e/jaMvjppsWNWv7M/iEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
	b=F5g2+8QnSTbSZZbo8tN2ISN8p/ewIFiXjc3ry/DOs7a/j2zXK62yT+nN6XIwu9MD2zkR
	 X0hLsN4BxhTsMHirLGoyFMjTPHygTYOqBi65r8wXryBkl0ps93J/FrYi+97vjHvwKpQ8E
	 si3X+8KJHpqManYWC9FofW8xM/x3T4svZjAds2XsUWraSkuod8ZB9bXgavgWwtP0tWpBp
	 3zyFLelPKjPwVwLKQw5EXewnWEfZEnAo0l/Fj9VP5tuHswfgajfi0N9+yoiMEl6UCUd84
	 gk3BuKKzkzjz39L9N8iQ4vp7OJOMHq75d7H3XXOCcpvfDvGnhqloK8jmbxkJS982UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ECF606A31F
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ECF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso7105706eec.0
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277873; x=1797882673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=Ma1TguqmOYrFao5cSgCmN29QGO7YK+mh5hfhl0gN/3e0R5bQ6S4RYRu2u1vHi4SWyW
         VPcbUfhIJWI7cCKwmcow8KfOHn4k0T3jYZAF6LaKN3Rc825BfMMeqXBQWplGTytRj9pa
         xKGpFPab4fXv9GB+TIU4DYpGmLKJ8ULteKIjRazC/C/1yTpxuemmlAB6ep3Pm0dBPJL6
         V9sz3IbQbWzaRP3UL7TTfR3qJu12ARJ1ZUOumHdhrrztb1IYpb0/kK1LZsE0p9/wijxu
         ScnG/ikLEkiE+1cmGjhzryuwTKcYweqDxnVJtOXkGNW/f3SklErl9k99ZV/KyAN5O/vK
         056g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277873; x=1797882673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=E7k8ePkVXl1/nkalfU3aTqzovRILOvep9Qvpn40BEhKISvFAURcwFQ+W9guN0R4aH6
         7RAxJvfQNoUsxyLCqiB+cBBuTAZ+m/G7H25vxkTbFdOQnAB7eIfcfUiDd8pzYZAqsRcj
         WPCJlmFqf3UK/QGSRLZeX/azs2sFCjVeBad00Mi3cnnfwvfCaXS43KskuktVQXWZop0p
         o0u1sqwr1yYfYU1jBBtuldX3lvAfq7W7suvtPBgdG41x8Cbr4BmIbQjQNrNDQhQL0g9l
         /qPIhZxXD/R9TNuFidt5UuYKvnynJ9JIPIL+z+T57d8Vi5KuwMCeWbJgsUp9+sUGVvo+
         s8/Q==
X-Forwarded-Encrypted: i=1; AL+hErEakMvHL2RHBoTLcDPyN2bqsC+beLGmMd6+iO+8N9jP2n6tj4W9xXdLVUStQwY/IW2spws3ucWtJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJXGtgrve21BsCWBPv/GBof8fN6vcfqJCajfJlXK3tOjBLaVuw
	juFmxaQm7av4nmKPZyfAdzgFrcZ6616xqpr8qjSaIr8aBi1ocDFN7jmGAncJdm/ycV0=
X-Gm-Gg: AZFdTZe86dC5EdCsW6qKxCNsqwLrYCwzA4KGvchCjCfkH9ORLLWP50t8TQKJVXg/Wf7
	TyPUX8hnr5Fw9mukx4/XiZ9jsa/zjAken1stHKDqBvPlH97FAoYImpwM0h+JyM0ZNwKkpMMlTIf
	3CARGU/ih1QNbTZaOLkVHauU2ZJ9A5Dzfwpoer+ymiTbRAq7Fm/+H+doryHpK6aksZIGJl6xdqc
	jGTaXuI3iQxE/z+bO3mEeNyLPdco5EwtFtduCe7OAXAzki2HnBtJBzoWKTpG191mMqhp1WRKeaZ
	Ly4DJRl8DdDZ8lx6OWRgy15nBxNbhaPTdqhPUNevK/yQzUMieNA/5ifbQz/uYI1JGAzXdrPrCEG
	b+tuJm1eRlO8Qhej9ClGQr83CsnkHS3tfiAWpQ96pQErlF/oqSFBhgrd76OjFsgLFPk+C0N4GMW
	ktnUsAd4TeHLvWn3QfQfhB/yKAS/aOhmVQ46i/n0fERBz5+MRiQJhrPr65nV9HLx/32Gt+JBrCy
	wYcmbqzTI85g9GTPxexnF9F91oKtOkPmU7Y45J3tw//roKoN17yEsL4zrwNjTINxaznnfbAALSw
	7ukZj5euFr+Nz6XcfGva7ZY0UKF/rEivBBJi5ySRHYzhJt9tQcMz8T/qVLOvdlXl2FuEnpQ4BOh
	iDUfJ0zJYgxnQxf2YitMf428Ik/Va/JQ4VcqhQKssZmDeROQPkDtuili2y/d15vI3htpbEQ==
X-Received: by 2002:a05:7300:a199:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389f6485776mr9814184eec.40.1797277872846;
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm27002286eec.21.2026.12.14.11.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Message-ID: <919bd240-7eb2-4a46-a561-107ec0016cef@kernel.dk>
Date: Mon, 14 Dec 2026 12:51:10 -0700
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
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the
 maximum file offset
To: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>
Cc: Paul Eggert <eggert@cs.ucla.edu>, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/21/26 6:37 PM, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.

This doesn't appear to be generated against a current tree, please do
that.



-- 
Jens Axboe
