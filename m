Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664600;
	b=ffv82anAJZProWr6qGaP6O5BIUq2TayEkC/inOo2SGBxBPTFtoqpPUe59mKIQhawoitM
	 gAUWWIta+TnyFvbfLPC0hPtN86Bw1eQoM5CM8/ALQGHGM8Ycoi4hIzqqgQjZV6zv+qEtM
	 71l3wLn7l7uly1hvoiUv7FJvzNtolgihG+0KWVfcvv6peslBpdMw/+Q1dsO/g/t8A56cQ
	 GzHKTtl0oX/c/EFa9GE/P9oJHxfBhl2uNBtyf2HxVbs+nCURpXcy/lCB8ZgP4bpM78VSv
	 1PNJbUJPoc3bB7WZRoYqt5f544nWZ4piQ5Ovf/SL5zKT36hqn8eV9zOu++icXLsYEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
	b=rxtN01uxXeRZWHtWsVKudX1shKU9tDE+HidmrRv4ls+6nNJFwWT0UX2VC4B0kh6woadW
	 45h+x5/zSIvXHm9bA7/Ka9yO60+UI15Cr28/h+dw4I+JlySjbqtI0OgA/n3pEuiH7RScz
	 Ubpfsm9B2BvBjUB3GqNwLLs06/DkTsVyuusOW4nHQuPSmLPlw5tim3Or54jIp+ImRCb5J
	 inTLGMA8mnUEtiQe8vUPV9/mU7tO/Op3rAjvPfjVJyTrV8asL12iqANbCmgwIUHksCIpy
	 QyK3klx4+H4ZjbkxqWk8IK2/XFj+ZVYc99NS5aUD+v2x8vD15cIvOj137mBn9kH3SvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01579606A335
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01579606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so5067058eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796664599; x=1797269399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=etO7zzUvrX5IZYGSUft2ZbZOqiVJceGpfd+qAi3JFLj5e5kUEy0RdhoxQQAGHGml9I
         gu2ylqfSDAvMT+ViwcaYN5X+d9wNdHmTqru9jHWogmwbY8F7iHw1/tYn7qnT84l9Q8eG
         xF4QEdzVZxOCQRtfizxjmYmu2f1mSQeopn7L9PgSgvIsNJjqxOVQqN6RV1UhwyLat5qz
         ttkux9I1JPG3xylpxFANk9ElPU4IBBSa1902TYOwSH6eSlXbeWHlN7sPjzBffgW7B+xm
         9Gpi00QV1ABb6R2PUseM4F+0jb2YwicZm/yPQ4wropqa7y37OgHm+xnKkFVYlBYALLWZ
         NXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664599; x=1797269399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=pBZ3PfdtSvvq9uV4yoyEKtDefFBi1fB3tjt9srjYhrFeqQDhf3clrovgufPj3wDErp
         pfiFYHGP0//INTJ3rPeqFhjH+kEWFoTZEFjB3w19TOKFeKIBPFMwq4FG3WeFa5FQiKzj
         TOTIqTMP7KKqO9n+dKh83zpCBgCkQ++Zl+4huIN6p1Pd6XJp8vrS0rl8ofE+PN0+qg+M
         wY+ZBEw1l7XZTr43cS6KhSpusTw3SBMhTM1LJH8tJrZoWkmLwmRMA2d5SAtSivDl0dqY
         kqvJu1OoGqOkd1YZAM/n+wa6z+GeUbCA+KrSrpBWRo15y05+38HzvUe2GpEO77DRIihe
         WToA==
X-Gm-Message-State: APuU4Z/63zyB26KFnxuDXMiorlmB3bSYx9Y5aQGBkE8ymDcv0I7zUY/4
	pHZOUop97ov4jAvB1h+0iH/uk71VtwF2KhAD93ijZjB/9Z6liNUz9XEHRhhkhX9yRUc=
X-Gm-Gg: AZFdTZewroL2PWEGwDPZGj45Zu9wwhWyqQC2f/Ny5+vgIROeVdUunzBONs8ifAvThm8
	jTjzdJEJu69fY6fQH7VxiRTlY3CW3eXmABPXqLpylGuhgETodbstNOSzckF71RyMmBsxKNnWR0+
	KPTgKbrKj6xut8UfUq4dDEbxTApdH1l4wo5GUcFWUK9vxTmDsptO0EBlEgrAq0OhgascKo9h77G
	lMnQf4HPMw56negEdkBj6tMdIwVHgDLC5falDszm19PNUugsUk5tcBcQg2qDoTTom/P6m7O3hqO
	A1/dya1cul+ANA15MmVDzA90oy/ake+GqYUIB7UWYBNW5PQ/jbWEl+xUQ4rBFKwkE2lwtykH5Wd
	Q3fe4h+HsqY0fGt3z+AxjbTkOkRWt65f5C5wDxDxkEueZkkrjARZg/5rdVIhOPUYwdEX3cO5YI4
	Ne4tuXtRPqGw3njMxhdmYUv5N6Ykh7HlRvfATk0dMZuZKMV6UNWtHb6K4gEfEig3gRMDgFLrSdn
	tQ7ndtg5AZ6LwaMl/0HtoB1VRFQNy6dDCi2kliIq6d6eCnKiJHl4cJ4MFGfWQvj2d1j9JHsmvrG
	Dq0heBxDfjKtfa2vvc9IPucQ/a/4Nq/Shdc3KXDp5yTsC+m4+WASNLXqWbjJtUSoIwUyukKqfvJ
	VYRbM+2ppMLeTTBnn4Xm50YLw8HAnnRNibrtSGDZkdKHb8mM=
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr11774813eec.38.1796664598954;
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm46203745eec.23.2026.12.07.09.29.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Message-ID: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Date: Mon, 7 Dec 2026 10:29:57 -0700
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Juanlu Herrero <juanlu@fastmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 10:25 AM, Juanlu Herrero wrote:
> Hi Jens, Pavel,
> 
> A gentle ping on this patch. Is there any additional testing or info I
> can give to help with the review?

Queued up now! Fixes looked wrong to me, I changed it to:

Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

-- 
Jens Axboe
