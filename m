Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614522;
	b=gPI65ecVSXBbAFSzY00Soo1HolBLrVwuzd94bX5tsMAJZ54EIJOTOsOfB0//An+RS/nd
	 gnXP4F3/t8Mbm/DD49f/vt0fEfpMlLWqxmoqn3jEP4lnziQZEjD9zzjk6Hng1cwEv6vTX
	 C1nG9FIodvPxeC03b2CqM0D8z2kp9tZYWo2OD7OAcdzbADMTjBUz3BGDy+K5hh6PJ6RVO
	 D6d8v8CtXzlk52RJJcvkKxUqSAFGMiOtxuBjXuU9zXJstzweIAyT47adQ6Tnl1P1IogDZ
	 +JAK/YrqXyAEuQu8XDSgQmz4hDGU/8frJKoDj5zxXc/8/vJCIjjzZ/IVYt0HVEJfOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
	b=ACstuOec5sAalVf2dal2h8yKM5beQDOuOhASIop5o1u/8PLWT6PXCKj0kvBNEJFpIxGf
	 c+/W9rBe3woagTO7E1a9qXGPVLPszqkXiE9vilxmBl88g+ZZNoz2lSM2z2yl584Cn8SA1
	 8O789j1QNx73Jt0RGdNzBM+GipDUrZoo9F4xpex9E6/Vnq/x0Ymdhlz+++3hvnEwo2DEc
	 3RB91+bHvDDe6301ota2efZ0CA/t4kpXkxadwA70dgvzRS0LFaDa+N9QLUo1nUX9Jk2DW
	 75HeUamNsKHSFhZ99MQnO9qLRq++Sn+xHoicbx6NoRLSMv56WxgQBLuJuUZBTLO9GZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="b9/qldos";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BF6606A31F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b9/qldos
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso4381740eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614521; x=1797219321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=b9/qldoshFgeXn5hS7lGQfhF617knbTAXgiKM0yKoWnlrAzREF1xpSUNkwTg6vdLya
         L4CVnt7rQmQehxroh+NiKJUkkRfJnsSiIY6od5Gn1pzvpLnl7j8zT18wBgVaI5qQMUzc
         eR8L6DOqX38abUKql6OcQ4QgGZX9DLM4gPD0LzLGBgMuE14/J3O906y+/J9nhvGimOU8
         7dBgu81njeA8fD1/wqoQ5oJ9dlDzz1J25nqLIlKzBS5u6kf+kA0sodT0ZMuQqokr1kIP
         kXv3SUp4u8JwoxZ5FNFASWXXoLSQOgB1NYLNAeitYq22r7silFkwyEgoEg2gL/C2gZN8
         7wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614521; x=1797219321;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=RhaXpyjDDbWN9MWSlXgfEYEc9PyA2RIzu38AtnbiMwCvP3WIrOwXpoiN1cAXegtrcu
         vZlU4SoE8qQU/Z2wX1d8pXd75xhhs1DuHR31WQ6Kz1DBdAy2gYfwVFwbjeSws6i96BWs
         KQRt2qltEn0/ikm7ar+QXy5ik1BMlNaCeovOuzNYuk6wqbtZGjn4446eX3IvwVY5W9bv
         0toG6zOi6LJXWyQtBGtcptWZqb4K7b6MJDbySw8RsuWwauYtSDIEzgWZgKNMqb6FFt8r
         3shWBjUTQCRY9M5J7NJUgBkRc0pI9RbkcOgYJ7VmhAr+vJJv3DHv9+ivENjtrzKm4CrP
         vvTA==
X-Forwarded-Encrypted: i=1; AL+hErHH1kEW3a4kpThIrX3JvgC+EEXoxkR0LJk5aJQTxrFywZu9q2vQiJjV5azcASrp0Qgl/OdhBRYREQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4FN0wkOO9JWZpS0scGAG1VHY/P2pZHtZgcMOrl4z3bWIYMPYF
	aScsUPFovqLCit3y6t3v19ajtUYx+hqKx2y8e8Iq5JEnJ3LnEWt2eTiDc/1LQpQ4L/s=
X-Gm-Gg: AZFdTZeVQ/r2QcygUoe7tStNJcDK1EV5obZyaq/x4z+85i5CzioZi/xMwcF5ROSVKMz
	BqucErAj4JNl/qSbHsGdZf2s4z0Xjy2hQhI5dN1R9sBSe0Kr7r+Lvo0x27eCvNGC0tZO1F+JNz1
	hZdfWVT7bAQ+Ew8TeR4y5zqKyjQbhTXAsIaH0gEMQucXN6NfqgIeXageXUSjRur9PdIUZ0hHq1K
	ixpb/mHqN7LwQRsdZKtraknbQre83SE/r56UiPFkeSfJTOdTvtVc3K1bQEOC1WkKQb8kU/sG0JM
	MO6cDsMegK2gTts5tVfKPkEDXGaF064z+o5DEk+ZoXyL/MIZOqY7VuQq33kRhImWB3sWjVyJ/Z7
	/C4tK57pJ78vBrHTtUB0lLAWqrQBmhHrOJ0e8QP9NhVaslmdl1dBqBNEU22X8DBbFi7V3A4C7dl
	dWD1rJ24xEcbKaqHsvRq+I2JhsLCIE4PXoz4yK+CzwXyQMDvLyFKWpSfZQI4tJQZmh/+5EZsPtg
	MegIOIXxnKGHrAXdOYHBE8yrLs2BQhP6ne2sQerCEyDd8A4U3zx/490LYj77KMWsbNXEaTB9945
	p2iKLtX4DeDiSCwoJabGosZJGtft2DVz7x7lX+eAAO1hxL14NyedbSYATwDUtrsFxHzG1KKt2UK
	z7x7VkL8dXHeLbKe8agUcY+1fND+Y6Q+dcBgPHeVNGJOChvK4
X-Received: by 2002:a05:7300:828c:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3875216e324mr8925462eec.28.1796614520961;
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
References: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/futex: don't fail a cancelled futexv wait
 that got woken
Message-Id: <179661452026.271878.10279056134271378687.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:20 -0700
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


On Sun, 06 Dec 2026 04:21:01 +0000, Hang Zhengyang wrote:
> Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
> wait") marks the request failed in __io_futex_cancel(). Since
> commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
> appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
> of its futexes woken after the cancel has claimed the request, and
> io_futexv_complete() then replaces -ECANCELED with the index of that
> futex. The request completes with that index but is still marked
> failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
> success CQE is posted while the CQEs of the links are not.
> 
> [...]

Applied, thanks!

[1/1] io_uring/futex: don't fail a cancelled futexv wait that got woken
      commit: e0a4ecdc750f4bbe70018a6637237c3f97c2f2a8

Best regards,
-- 
Jens Axboe



