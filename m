Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665182;
	b=H/THun8P6b8z+BsaBya+E/FiW2Wuv+QouAWOSLzbpLU0YaR0uBVMyhd3f81zWKc6UN5r
	 6bR41U3yIB2DN8UliawL5M/J2CwbNQzwpQzf5+2RY7SdwmVfuBL+mqiKCNzSNJm/9+J+v
	 J3s2fSvZSJXS9gRL9XCylsdy80/uJOMfy8Oft3Q+nIbccOQ8dKOv9s5T/rK+BT5z2IYJt
	 pOWqR2xeuUaB52q+fUO3YK1MrtmSWXDdee6GuYtQJPvqKSrrnh0w2RS87cDwKy+A/eKYR
	 6TNL8R0AaPRL1FW2LcKZs9ndSWwgBoYZmQFCj78XRhGXQK4Upy3hHWhspTozqax9Tyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
	b=qli4R+miD/edYeabb9pCQHXmp8WrugVtSS6akxjVwY6+f6eQnoXzXFR6AWVz8jIrIv1S
	 aq2oH3tOPSEIaBxss5Vb2ScbEsFm2eXIXjIKfog935JoBeVPs7N158hf6D8npEeNV9HSW
	 3JYO+KeIMua5Jsob5fA4L6Ub/74jBW/MqEUFrmegVferGhYrGQlUq4yDXAR2AZyLPwIO/
	 UbYTmYNnm1kOwk9sYNTmE+mbY+mpSNeiaxq+QcdKZhruJd+q4CriE37EklJz3BjC4s+kt
	 v5QuM2JsE5RIKu3S4ghMz85YXPKEEJdOWVDVf8vLncxmEId6fPCv5YVxFTvUg1fZ3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E17606A686
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E17606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so5080994eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665181; x=1797269981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=Y7d6w1Fs2vp7djBOyMmsIgl0EgnINJvWjdK97rdvUJ5YZrjmlvzt8P33Q4+R1TyMp+
         cnLLl/38MklXDAcYfw1r9P452iL8R6Lyb7dSs5aXT3HcKVVNUKkZpwEDDZ1rRwXhBNzx
         uGE8dwa0NIv2nYFcNxTwqHBDoxME+f4LU70KtGl1BqDPhJBBNQWUUhLubfKFHGbGSo6G
         E5Rvv1ts4qkzDYB8CkoL5FPgbltGgHF6LJ7/dvs51UgRIdLFuzrKJnn/4dbYdTk/CULP
         tCYiWznn/fYIOVFSJueZzLY5T/xnwUWIV0wTZXSudJq5CuNu+WpWVLdGnA2HbhgF5/bK
         fRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665181; x=1797269981;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=CRm990+LxTa7NwBbjKOf1XNRaxk2dROXllXyJ2vggqC/iGb/hwz/cppOu2PoptCSdY
         Z3JedYxxPKxfMRRrK2usF5iTnCOgcsu6Y0uPt6d5v2VsrKGQ5nPI8u2sgJqCO6xay8eV
         M0V5w6ZL5JaKvMQTGxSI78TFEJEqc8GUc36lJjOQLjprfjVIIYyAQN1hKhYfBfKAx4YW
         NRZCZh5TaIXSE3FeNsXPNk08v9UbhQhuYQSryhetlZpuJio+g+FciR9zsiiocQyBqBai
         v6IneAGHCnulyflXkDV0FBZSsXCVjnIMaxK6httD4OzcNyd1QruOIL7roPMLqAvtNkU7
         9HeA==
X-Gm-Message-State: AB4q+uGiw6UY/poO7JLxuBd/Ij5BUmxydZ+S6L6UMkRqv3gKbn1eUNVp
	xNq8xdz5SM91D7NHLSO5OpcSvuX/WGXbRCx+kXFtE513FrFCYCl1DiHMT3a/s4+Cpu8=
X-Gm-Gg: AZFdTZcMlDYKFtEzhy1Yif3j0nyrNQMwPkVK2NppMFg0wVbuNBsdT4JjkOAO0+B28KC
	OdXY0AD0g8ius0jLYXYIKHVWSLVluUu64S+eyHT7lF8nbxjUa0Efzhk064bmE58sieDT13UUlAy
	iN+QLNddzOccRokp7CM8LJYNJtPE/ASIR6s+DJnE8VzlVpqlkfcVY9ICN9aERolNejwvMblf3l6
	R7rsLHaAWTurMnTknq9FoAGTFLVk6srPapvrJESdd/QvD5MvoQEcpP57hNgHVQ7vbbT/mWpUmS0
	CeTLNq2ZRlMCqEOTzs4d0n+RecfMcf4Pi8GB44JF2NntOAk3JXBK/tDIMizhpb20UvOZGm/23A/
	c11gIRRsE4As5/EcUSnKfc3Ul5HwUdOPLSSU9jWszoihRJlw86xqA4KqYbIyRFz+GgFVY+tzGtv
	fDVI1gdOG8lXj8tU/SW1Q39hVWzE/UTv6TpzHPbV0/EzCzwHcWBxwma+e8EeHy17BtSMO/wcrwo
	gb5fraB2gE/oLzdhaqw6XKA0bhM+uLksPQ8wBxuBwQgDu8Mvl8NmBm/jHrTYYjC5QS7CvyqOktI
	5jdCAI3d55LiiVKlWMf0onhPjkFqxh43JONgAJpDsebTGsHu9tqzkmVBKc5ECjz4uva3hFtMj+Q
	g/OzmU1fPnbzVKnabPxpLmnpYymj6a9UPJutt37rB8M0EzymksesOb6pZX8CHffv7ZSQHtoY=
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389aca0f164mr34251eec.27.1796665181376;
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, 
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yedidya Feldblum <yfeldblum@meta.com>
In-Reply-To: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers
 before ENOMEM
Message-Id: <179666518066.30850.9964889218308759448.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:40 -0700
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


On Mon, 23 Nov 2026 10:07:04 -0800, Juanlu Herrero wrote:
> Copy fallback can return `-ENOMEM` with an empty freelist even when
> reusable buffers are queued in the refill ring.
> 
> Drain pending returns on an allocation miss and retry once. Drop
> `alloc_lock` before draining so buffer returns can acquire it.
> 
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
      commit: c0711eab8db5c462a6ffef5064fdeced3cbc39a0

Best regards,
-- 
Jens Axboe



