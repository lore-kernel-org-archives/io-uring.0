Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997194;
	b=zTy5r6ogtzVzbl1rd/rlZWaVE9ylZD/+16O5GM5oRBQe7WeC4FeBg18uhcogH2R8Kmc8
	 RSjE5Otxzx96Esu0ZB4G3vjY2B+j4COEnFLmI2/8ptJc7ZceuytKRe39CgsWHdWeIrsmO
	 9xXjraJFtIKx+k2xLcyT5eY4UJ3xaPDZRidlmwgf6GYJ1zCl2A0EzqHFNHIaffXmRmeG0
	 5IA2+Yr/Aafy70DyryP8eGkCA6ACoGbpTRjdcI1RQwvPbV1bEEFb050m6IF7HizS3vKwE
	 gHjzPcCyvlWmKl0O+GBGv9DJITNJi9lu+D222542+n3XQIPv/G5zFC9W+hmiRbB0s6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
	b=rwOsJ26ijkOwXL0aAskzCaasJ2170TteLK9MANz4pPRDGeWx/XyooJU10faj1Ux8zx8N
	 8qDyN97XFQOTYuqi1x+vJnEi/2K0zdrcav6lIaNmpH/rQDPRACmO24oAGPA+FLz2FAdXM
	 3Bi19imB8GtT9Usghw0eFCRDc2C5CQZtUlZAyXmMgqZaQw4wHMBhgoH+FElzjEDapW16p
	 xb5pTkEZPIrUzzHYxN69UcRDURBm9o74eUhDoRjhNFyXxSrBlSQtLaPcNny8TkeH0qhEM
	 emZX7Gbcd+rui7B5TSymmEAkxDh22vDTHfaXuDlG/HQBuQC8cBWh8SDuIaEbnRCupSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c6MY8akP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4039A606A685
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 03:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4039A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c6MY8akP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso2433376eec.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 19:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997193; x=1798601993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
        b=c6MY8akPkaHsi6wLaCWoF/LOskI6evQZ1H2jPmjQtDPqvB0S6vvv4REDCzI3tK3z9N
         1QQ6CD/RkvRimOYoQZoi/ZTPsb3zNEfYr0MChrhZ8QFlh1MnLPkj2gst3YRM/JSjCkLV
         IDv5r4EG9J56JP++uu9n9ar3iZwdXVsSY9ng/mspr1M8Ja2NvJdUw0xPq7eKj7AEyVXj
         Au3LddbGvfzGKl2YYQGLVKlYODTibXuuWuuGyfYzH54C/WuMEoEFyDrJBgoSntifpgNU
         JlbIxSAdVmpCzIOAdzJfW0be77ruE/NkUihg8t8FFo0+oWWyUAsJZtoPgXmfx5m/NFEa
         pCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997193; x=1798601993;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
        b=mDokXFRSjhHhU3q0XH5Vx50ie97Md4AS/IQz8cLCMUdLkPpGmogFBxukYBY/WAkLxR
         HddGWdLibGmGwH9Q4iY+fEFjSNNP0F7b4sboisAHRtWPo7VcCWGuq/FziE3vsnDsFeig
         o+rpktA5hyQbILyY5J5sqJZN3KdvDh9tqRYNlgDjoOg07n0t4PeriZez4/J/pkavtsEF
         HApuAgTQvk/wAadxrbbIWNxQFVu7RIqBPeKJPxb3X9q0/PyjI1p+MdvqVPbTiNBVHLEY
         t0tyEDX6/piRB2PatdtrrxrB8Fze4JvQ7BS+6hfXvTRXjQp9pyDlj5kPg8u55bbh3hPL
         Xjvg==
X-Gm-Message-State: AB4q+uG6ET6Y8hxhx5dSK1bzT1e9D7vJQxOLwtL8pFSmuEUUGsAyTbyX
	Gk60A+LN6mCMobWqxV+1MknPn4VQXZH17X/rvLiju1WjLckhs4fWM1hxptYpxyzi5bA=
X-Gm-Gg: AZFdTZdXE6SBKXA7AP0ItptJZnfeFuUmd/x0FCIHOOYbfKMogaeA7Z0ch7ddg1ZHXDC
	tm7+d9RrnwLwNBy94/MniCjoWWi/zjKv7ML8beYAyqDkVaFmsvqe7ZmudmaBoTziFTMk5mG2Z0n
	MhE4IeZvg6evxu5w8P3PzXLYfnsE6R67yOu9Wpf3WESnm1q0ex+dt1omWqchhJwVZvYgRzh2FTi
	QaSqjfwgQvD86f8ixeY9nNpFJeGMouIgZ/t/EG9uoCWUi+yhAiciTrZ9FErK7ochUfKh0Pdtbn/
	fxJ/BtUMkmCA0h68VnLXf/KJpIgzTIUy+CHCkJ3V5lwbTBdkC8mp/iquLjMQUQEB6LFG7I20h+y
	BNq2TY7dV9W7YXSR8ks2JuO39Lb3gUYSgb+M8v4Y6e5LmS5TSG+1lf6ap05TWkFxrPJc2iXF6fb
	8dl0p92y+tGnigCWOMZuKjlmPY3VaHLM5ncqzzHg6U9/o+ghe9j4VxEVJEh1V77xTpMlpqu36jt
	vIe68YV8j/INW/RuJ3ZdDMudwNhOGSOtXJoxpcbGcDuJ70D2yzA+D+PH8zXctushHaTfLol6snM
	C3jgcpfJNj562ZPp3HIIgqp754rOzws/VYthCT67knnsAKDHEQuXvEs0/6LUVbhpy/GQD1Os7Mq
	yOaS5ralxrpKFisAG6inyzDgoG9RqIqe1EjXuWGNZ84Ss6OAPPCTwk/13O66wxcLf1PfqFlty
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr5941925eec.3.1797997193338;
        Tue, 22 Dec 2026 19:39:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm38377940eec.1.2026.12.22.19.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Kavish Sathia <kavishwer2301@gmail.com>
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <20261219122836.62140-1-kavishwer2301@gmail.com>
References: <20261219122836.62140-1-kavishwer2301@gmail.com>
Subject: Re: [PATCH] io_uring/poll: don't claim a wakeup without getting
 ownership
Message-Id: <179799719269.13269.9719641066697871674.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:52 -0700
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

On Sat, 19 Dec 2026 20:28:36 +0800, Kavish Sathia wrote:
> io_poll_wake() returns 1 even if it didn't get ownership of the request.
> That tells the wait queue that an exclusive waiter was woken, so it
> doesn't wake another one. But the owner may be about to end the request
> without handling the event, and then the wakeup is lost.
> 
> With two accepts on one socket, this happens if a client connects after
> one is cancelled, but before the task work for the cancel has run. It
> also happens if a multishot accept ends with -EMFILE while a second
> client connects. The other accept is never woken, even though a
> connection is waiting.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/poll: don't claim a wakeup without getting ownership
      commit: e7b9098db8b18fb4371855c8917f11a6a042a2d6

Best regards,
-- 
Jens Axboe



