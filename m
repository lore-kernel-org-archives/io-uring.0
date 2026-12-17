Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529036;
	b=zKs7aRe4R7Ax80MQ8LNY9b/lQiNY0uwlTgkkoVL0xmYHAsSqWLZ9fLmh7QDBjis/jzrB
	 lM1+EaCKnn13MWBFpUQz9uz6jfV/7TJF+Z/XOtHikFGBsUX7re5/avygsXf0l2oebpofD
	 22gQinPkGQfmob6RsSn+qBhcrl93YZFIk9xhg1SKa/G1YINuGl5fUQV7Eb2BJ2kXUVjQ7
	 dcRqNbkYDIKxD9FbmeFE16BBUSLTy2w7t948zIfyMkJpRBjc17LPgZVTOdA+7zhupKDYH
	 XkROsg3tPneeiSfOToc/vGCc4huqvuq5Qk876hYKbg7af3utIUFW8UnNyv5yYq7zZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
	b=4J4Z/+vtIQzO8lQ6cxrYnsCtEHIzS+dbbpu1Axdkcg0fZsBMMXy72USr62wNYFnd2tRA
	 AYSVvH40BWAdiyWID7JzcfttUWOSKScPeUen3rNMt0TRlkCXJACUwJYvM++EylYNTTRzO
	 4IrndGrFdEMSN9mVyNzt/Ayr1PfzoiZCoDr88vSQXEJye2nbE1gd72Cyg1HMss7dIanYD
	 R/BW6eG83XE6Fauw4fZGw7yeix7D3B1c4n0UGokmKTy5lKDOdiMlM8o/usIwUzzbTgLii
	 nTGs23jhYQmdihMzBzKWkVQ/yU53EYltiDZjTAXv9IyMxzcNxyCuM5O260wZPQFAvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LHHeWfgk;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7199606A33E
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 17:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7199606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LHHeWfgk
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86103aaac12so829795a34.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 09:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797529035; x=1798133835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
        b=LHHeWfgkWCNdX4DuGxs2unNPlgW4vy06wK6yTOx0+WksH0xsSjlmQmNwvXDFzy6rbb
         P2J5GkVziRxfeiR45bjLFfQi9m+OqJcKSQwmzxU1AnK0R268A+34+ULv81vBdk7p/AlS
         ZURgSA5MSumh3NIiSWa1eFeIoADhmDShisS0cHZ+ahLyu8jQy3g+iB7u9aJ6iYok2cHQ
         vMOISPLpZCLCUCZORCS0Ya4XHzdMPAtpKAW4xI9oINqzVMUq4Mfj7rBCMtmWk/gRWgoh
         aiVTB1DCcg1iyZQNg/x0w9AxdWc/SGrqyQuZo+PzTALzN42Mwe1H7PH0iWiGm3mzjJwQ
         /ehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529035; x=1798133835;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
        b=1oIaDYBWq/KmfOQ87nm9QvkvB1RTKT9lekAPsKwh4L8K8UjWlEESr5mw35lG+JZrHa
         t16VbUIe1k1weRRpB2OeUb9MldVTgwCF8OeZlG4pt+YgFFEEKcz5646dvhIcoiDQ9Xfl
         2UxLudBoRRiBf9wFUmMdL3uXEv05QuDsKdUS+ejbv1bAcG0QdQMKrKG3/Y+bBKbv38xN
         4lIUaLMQEjDL5rWIXWAkgGRyADyAtbqGvuMLsHE08/CzDPeWhkeawpoB0r1gV8HnIdgm
         0oiXrH9ysSN0Hy7mJmx5rhwRRYU+GqUqwZcIQX8qBIMipbOd3DHSPmyMX6tYCziF80/6
         uYfQ==
X-Forwarded-Encrypted: i=1; AL+hErG7QYCW8wUxl1EVv6PbGeYsluOzvQIRGTtmPV49WZXh2eQObUtNfZkYXW0BltSCP+1pGZwOE4ylcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHL9/bnt0Zxt2ngWK4JujIW+0Ux4YLHBrW7wbrjg7Mf1rufWeW4
	drMo43Bty4wSCWl/dI7LND9Pwn/fBeutBbXcQMnEEHslmJW+XBPzDkRun/8pdzMJuzlhwtY9fo5
	VfiVbkbo=
X-Gm-Gg: AZFdTZdwDwL8d9NbGugdcBs/HkrJIa0gVrllY1E1/WJXi5HqyQW+tlTV39cQ0z+UOeX
	HDLr+pPQe5jKijrXTYi4LUkjI9OsNLAyEEM4H1AG++eSgQuA7rZY2OOSvuvVl34lcRGpUYG3Vzy
	mHbMRQ0FCCPw7er4o0r6YdiZcvqqvgI8LH+Zjw30s8xRXiXKhLu+5dTl6szGtsqoXl1CnO6wFAD
	5Qb0DQTFovfLglMY0xDYXn57Wov7iJh1wrlrJlUZiokueLMwjM360Y08jyWJRunXGf3I/TXLUIM
	BIOWa/CMLIQYa9lPyZ3VDere+bmzW8/l5cA1OJC6vAUF0g+ZP7vr113xl9e6HotziLk8qT+pDqD
	laIElXFqfWuob1whe9PblLTQ7q0UZNSDG33Z4iQ/f6QaxXz1MFg3GFOl402DAlpm3Z2gIc0Z7Tv
	Y6/7wsdrIfg/53PvkHbZgn1/eSdggwbYcWgPvzlxdPGt0AumpavSCZCp8220jXdsV658imxADAb
	gl6yT9u8cgLqUD945DwBHgGVbz4i+SfPVt+UJw80WQ15QegUTM50O2b9BYfDbDkmGPIk6zv2u+c
	DNsA3CNI4uoj3Bq2AD62cDgnafp/iFhK+4WPxfxvZFtvl1b1368tWLZriliNz1qeCjSx6vVgkZL
	6wg0u2fJUar2CFH/S1syLIWrH6a6yAupmRgOvda4TKY6VU9yiq6Z17c++qKVQD9e100VN
X-Received: by 2002:a05:6830:6ece:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8663052b9a8mr1608315a34.13.1797529034917;
        Thu, 17 Dec 2026 09:37:14 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm9306000a34.10.2026.12.17.09.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:37:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Martin Karsten <mkarsten@uwaterloo.ca>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>, 
 Joe Damato <joe@dama.to>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
References: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
Subject: Re: [PATCH 0/2 v2] io_uring/napi: enable irq-suspend for io_uring
Message-Id: <179752903398.1987245.4272386207055170932.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:37:13 -0700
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

On Thu, 17 Dec 2026 09:37:53 -0500, Martin Karsten wrote:
> This series adds support for irq-suspend from commit 80b6f094756f9a
> ("Merge branch 'suspend-irqs-during-application-busy-periods'") to
> io_uring.
> 
> The first patch adds a per-ring NAPI busy-poll budget, matching the
> control already available to epoll applications. Applications can
> set busy_poll_budget with IORING_REGISTER_NAPI to tune how many packets
> a poll can process. The field uses two reserved bytes without changing
> the size of struct io_uring_napi. Zero keeps the default of 8; values
> above 64 require CAP_NET_ADMIN.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/2] io_uring/napi: configure per-ring busy-poll budgets
      commit: 7c749db8e589a39d2f8edeecde754143282abffb
[2/2] io_uring/napi: add IRQ suspension support
      commit: 816313307de7d58e6499f143ee84a740d7f646d8

Best regards,
-- 
Jens Axboe



