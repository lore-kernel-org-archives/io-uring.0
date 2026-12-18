Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599441;
	b=ayrz5dBiKcSZkmyxK1x5jVAQG79g7wbd1kwPSTS44Dta5x5YQBSTNjWD3OxMSgiCiOik
	 U+nBX8z7nu/IWs9MbXgeWisE1QA+8IYde2WCUN0gzniNQv8VnFTeuxnT88s9rt1sA7JtV
	 hmASawu5zyH+U4noaQzqXU2CqLLMuxLFMNW1vdeKNtdrwr0EqHKzlEPyAEzxAJb+MeKJD
	 zXohy0QfSpQjiy6xqHBP/zlVrKyibQDBNpN+drAepHUXWvPrkibN+wuJNTiq5BgudXfOM
	 rLBIvelQLCSWC5QDcUguWV+eDT+Ocam4QwNs3jQNKeS78xPpu2aWQA0CDtrdRJt51tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
	b=uj/VDhvdQTxj1XALa7VVZ86y49tZGOc8KVR0ePwdlQ3UZhT6DHj8HeVWlGucS2l/mfJZ
	 ND/SiA/9YaNZ7z8N4UBZlzf83nLe3u5+hayIZt06xlF2q5elhmPFAk8EAXV/eCFkmJl6i
	 p68rp+cvYOzU5u8XDQ0CjZlAtGarfwg+mAZ13bgFbyliLNDfbDyGzQlPc/Iw69BINQ3Tn
	 hLPlXJL2uVXKEFt3Pgj97EDM3vC2tCssOB7jqIlSMb23mZYezQ9ayLmV+hqpXyjoV90ZN
	 AIThwWHJk1nXqcMXAYUyeGooPiN9oR2rgKAXcH7RM8/TUEMRP9wqqSsQXeGUdUnGOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1978606A696
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 13:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1978606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso949983f8f.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 05:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797599439; x=1798204239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=OF7EH8JnUAc4g+GSkZ3YJHgszrRM7N0LyxxTBGYZjZ6jcd0GmbANESjC+eb19wqCJR
         8mNhlnFPqNbktkFjGhOwRsAWzyo2GtY/xFTEowX0O6blfvDtXAH9zvo8kUqbriZy2AjG
         61qpwgpKuS8cRMs2SP8lr4kQObrD1GPJYvPPk6U2ZVbWjpyemKTrDD+P73PV/5nLAQgS
         gnG/QQwQViOwlAKjktfNVa8ZoD74ygxuNagWgBD9FLYIpVmNlYNxLjAvPkTFyE+W4QjO
         K+gWkxhrHvIUTG4Hp1dyIcQGHkRCahcfZyjkXkaIxT8qrNWtE6ihNuFGUTMCMH67Vai3
         tPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599439; x=1798204239;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=O+ARH4glx0kImU3rz+bAlfyKSIai8gSJ2QOYVKrywg/BuM5ZNblkXuUa6Xn5QlZnWO
         lgoIM4X6ZqiecIY9bYEDT4plEkg369cBerIdTYpajdNWTGtP7Zo12RoSevvbhu7ouwSM
         13+AOf8iuhlpJyTWZLb9sRVrgYY4IqPiCsbGRCWiM9Em0otTy8geuhPFZO15CIF233Vh
         RfMGrdp1KbVp0MdcsdTE8fpNJfvrEBiQ2pUZo2xbeF5BszW0CHEFQffS7ZkKTwz+ecQG
         JL5m0JftBl7RWiXupccNHGpICxuW9JguRwFxcqzZ37ats83QDJV9KIS/aI+SCkr3URsI
         0XDA==
X-Forwarded-Encrypted: i=1; AL+hErFW4IgbsEifjvhSRDdynwrUWrNbSmF/4PjhbXnyu4V5LsAEAEPbpxF5kI/w+KGPYP/jVpfEBKRjFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwn68hg4uFwsPo6kQ7+TK7/kpNrfXfcYgZxAhFx0o3NUTqwgvL
	tNvwgVhs3TtyQ5APS46+ERIc486FMW7wFZBbpXENxeafcHfrV1TV/1PZ
X-Gm-Gg: AZFdTZcveP9SvnhAX7ThubYLhKKSgEJJ9E1k0kPQiRafE/o8au4Aa0l2+WHi7LEBSL5
	4SsFLgraak0zOrEpwzti4MBoDMIrBWxz+W06NiOAqEXj15FSS++rSsaWqFcVgFP3adhS2upvG+0
	fJVKJCxLn0j8qclNucp69KS/zUAXeO5hn/Ax5zTz49mioAOTia1XHtN/0ZTuiQ1HFxrbHuDxMYR
	CkYu5yLtRoafZ76fKE8Ezo77+ueAhHAukfnKLcFCGG2tBiS5kQBGJWLJ/VvDl+3w493zptR/+hy
	n5BsGMvXpJgJ2tVIWDDFRiqyoq+sC4Yh8k8kI+7dOO92PeE2Qlhw3HLa2/rJFpLjkb4lEWyo/Ne
	InbY6ulCS7OyoU+EBga52WcKo/rw6ND3NBQvALohK6jU9mUkI6SvTdBs1OZy9gYe050pXfMFNzZ
	FbjEj5WnQpsnBx6uMvNyknAtn/n4TeW7xH9M5mWXdoLuXhf6104bq4x4uwcOZ3hKpJ2CkmEjVbK
	WEGmpIlQkuaHidmZaKDzwp9RZwIapgdZJ8cN4W4O4XCJ3HvZLuz+9+LwCe5bEq9n72teARCQMBE
	5A3yx/nWbQNzU1S4XnY8FpY/dgndwE9sv5HvdNiGLbW+Ua/MryM1IeF1NytQrn2cY3k44GI0q7O
	sdTD/KAH3bOv9cd7rzF+rKrD5iFH+xaAR
X-Received: by 2002:a05:6000:3111:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4ed71576fbbmr3269052f8f.33.1797599438637;
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm20875049f8f.53.2026.12.18.05.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Date: Fri, 18 Dec 2026 13:10:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org, LKML
 <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <20261218131037.241c32b9@pumpkin>
In-Reply-To: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
References: <20261216165236.49641-1-technoboy85@gmail.com>
	<gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
	<07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
	<CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
	<883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
	<CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 20:23:40 +0100
Matteo Croce <technoboy85@gmail.com> wrote:

> Indeed it doesn't, aio and io_uring hit it the same limit, just I
> don't have a real program doing that.

If aio and io_uring don't enforce MAX_RW_COUNT there are a
lot of other lurking bugs.

You don't have to look far to find driver loops that use 'int'
for partial transfer length when breaking up a long transfer.

David
