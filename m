Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889846;
	b=oEMCnJbpigyz4Ev6MQ2TKKZKW9Sy9EJr3vslV5dagT/Xxxs4gMCO9hPVkjyh9pAS/Iv3
	 m3DZSakM8FaarKs6JbMK+zsXmfp7KYfuCWTxrkMCtkYvEdS8R8tNW4LRq64FMVG+34iYG
	 6WUBdx5w3Senimv5rRDWbBqhZbQyDT/WLydaLWJ6mhw4MMmn1Mre7XjWqWs1SQSinUPMM
	 OHVeDt+8bgBry2FuPoGnv5NN3GcCsnQ2RPjkSghpGv7H3ODyB4d66IIGzCaMZxbngQBo0
	 oj/0XlKzoh5Qf0QSUgl31MhS3hwzqHALfdE2IPFjCxgoByaNL0iH/s5SF9cuqO+Fiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
	b=fVVrHoGqT85dcWY2+2oZ8L8NzBcJGwb/FC5CoK8n+Hme+p2f6C5i1QdEGo9bI/HRsI7S
	 h7J7zc5ZnWnwCNwd9CCn9fbKpyEEMEwCtKkJvnvEGGRlMwWVpQDb6AYZnJHfolhV8soup
	 8OOXs8uThj6IuAzYsVnuVxD+gwu/1suOaWn8iXndueOvct4Agb9ZU6Ehkj4/Nd/T/utl8
	 9+kOsoc2X99V4MjcF/yJ8J3lo7SX5M4eUrpqgEcJcsOpmFqb9K8cbL2fB/z2QfFi4tdpJ
	 TQDXjl65tCT9RxJ249XLY4p39tRsh3xO/DZONFWvHEvYSrJvLwKvlMeVonFgvH2Y+lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/9Ozw+s";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB64606A334
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 21:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB64606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/9Ozw+s
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso75918f8f.1
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 13:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889844; x=1798494644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=x/9Ozw+s536pqp7czZ8VF+C2e9EJJd0adTNr3cJgA6MobjY+v7LodQuv4Wwlg8HW6o
         qDMmO0/lvYa3XHq6rzdHS+qfyzKpB3xy/Csq60zYlYN0I4YgKgGIbV8nDDiqee2JGOjl
         c0UrC698iKRqyb/x90j6QCeksUFVdwdB5R7vCOez7ASapMIW2ORT3rLGPaAsC7uUvAKe
         do7ojXSbI84w8RQoz7ScVOYJ7w2DZmnsf+s5uaFWDkaYC2+OEtG1K9T/93eN3c3BlNIa
         XGhnDB8huGZi+bDf3u0Ko/EI7j4MU3CFU+QtZHT2POZr15YeH2oAhdXZeMXHsqx6MSqt
         bqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889844; x=1798494644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=NMMl9bnAezU3xCb/uHesl2/W7Nft2G08A5ku6jYqu0dqa1IchvL93AG9+K7JJVQ1Xu
         WWVaCAO2/0MjJIJteWR441CLro5456ADdOiZ5fUZYVdA8IKxBtJbPRLM3uQbE40UtCQ9
         7dzE/qbtZ9TEf74iSdsgdGlY4Fz8CmeHdxyi81TJD/B5nwN9xI90fbuhQLHe/dvNXuKb
         sMfyVjRu21kIn+5PGApEgjfQBI9OKcIESvSXwk3QCmd8eJN7MmdaYI3jw28mmr4DFnLq
         SFQNesfDh5rK6m5IFtt6hC2Nqx4N6JCzy4bR2a7HfUqY4IUPmopcK2ArAs5Y/uKcBhMs
         0HLw==
X-Forwarded-Encrypted: i=1; AL+hErH0M1H2Ns5XiQP11ZWy9uyiIJtTupJefwp+Cpbl/NeK0m+loUHn3Hc+LpZnfUrzEtuCXSCTPjywbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjIemuoeRZr8gbVAihe4J37BaBYfzC6jhdAmNvdItqHGbYqBSU
	yG6SQN0N1VJhRM/cpt26zR6zAtXc7SiJCLgKjeLPi5pyfclBrgM5SD2d
X-Gm-Gg: AZFdTZeSWCNJlmyd75ggYXwHjB74XDle9E5Lrjzi7/f88WYkH5DISIu5Vr1l5wWiFbn
	DF/1BeEkpJKwS8b1yRZIjtRsRugw8jmtfR2c9yiFszb62uN5Le6RDEQ8CM1JMEcYOhuu2DOL3n6
	w7afen2EUEMxqQSYbj+w/gg74jH0yzzJXI9PooIJ4ItcNoGvAylghAXIlHG2CQqtxtgsyFl9s6u
	MCnVjMVndCObU2A7e1vw4c9zk4KNFTAKssjNYz2YzK2whNCOOV57/qOZIi41JRDVdV4sXvpQbJI
	/nnwXmaPeTvma+SfAUGYrxhDZdcXTDd7zaIJWHnq8nD7qcJdoqNMrct9WVj1a5xO9d43jlhdk1H
	GRmgOEu+W8KButP+sMzPRCJ1rrhYlOgF3vvOd6EuBnaOyxqHPkKkqB04gbHaXg2kdTA2nkNPUfM
	snFL5dNrua8O1FVmm5yj/5RCKJdfD8srRAimxeggdM1wVj9vUh4DMbad5aRjQFcBbr30kiwIIag
	rmBby1jRUIriRVAF9NJBJL6DF7vUXYGPA2C9MDVVBksWCJz7++lv0BxJrTqlEOVzhknnLsTNkQU
	bmY6rDLuKdJpD4mogtJFQNuOLstvIVzG2XMmTk0EOBiFgZ0plOnkehR+jgr3a2s2xqkjTWRRXJF
	P7jL1JNVKhJH8L/uPjmG2BclLz7CguimJhLx4BklVp2pm1/GwwG51gnsInk2VkE/+PUsgcyi8S9
	v/te/WD4XdRvg2PpdjkmsEQYeE
X-Received: by 2002:a5d:5f92:0:b0:4ee:f7d9:359d with SMTP id ffacd0b85a97d-4f005e12132mr21616f8f.18.1797889844348;
        Mon, 21 Dec 2026 13:50:44 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm21191102f8f.53.2026.12.21.13.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:50:43 -0800 (PST)
Message-ID: <1f8c6890-9a36-4458-833e-2cacea58c30f@gmail.com>
Date: Mon, 21 Dec 2026 21:50:41 +0000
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
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
 <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
 <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Juanlu,

On 12/15/26 02:02, Juanlu Herrero wrote:
> On Fri, Dec 11, 2026 at 01:16:20PM +0000, Pavel Begunkov wrote:
>> On 12/7/26 17:29, Jens Axboe wrote:
>>> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>>>> Hi Jens, Pavel,
>>>>
>>>> A gentle ping on this patch. Is there any additional testing or info I
>>>> can give to help with the review?
>>>
>>> Queued up now! Fixes looked wrong to me, I changed it to:
>>>
>>> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
>>
>> Let's not change user behaviour without properly assessing it first,
>> please. It doesn't fix 825f2764919f, the very same commit explicitly
>> says that it's a user's responsibility to kick the queue.
>>
>> Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
>> enhancement? I had plans to improve NODEV, but for now it's a testing
>> feature, and it's better to avoid changing it in a way that might
>> complicate optimisations for the zero-copy path. I'm not strictly
>> against the change, but I wonder what's your use case or issue.
>>
>> -- 
>> Pavel Begunkov
>>
> 
> Hi Pavel,
> 
> Yeah we have seen this in the wild. We have an application that has a
> fast and slow paths. The fast path uses zero-copy for large payloads and
> the slow ones for smaller ones leverages the copy-fallback case. On the

Hmm, so the traffic / sockets with small payloads are not steered to the zcrx
queue? I wonder, why not use non-zcrx requests for them? And have you
tried pushing buffers with ZCRX_CTRL_FLUSH_RQ? E.g. opportunistically or
after ENOMEM?

> way back from the delivery, every buff handed back, ends in the refill
> queue and nothing is promoting said queues to the freelist so the
> enomems keep coming. I used NODEV as a testing vehicle primarily.

Gotcha

> Happy
> to re-work the solution to leave things in a better state!

My main concern is that the request path is stricter compared to the "register"
syscall in terms of sleeping, and it might be helpful to be able to synchronise
the refill queue access in a smarter way than blocking napi on a spin lock.
I'd say copy-fallback is a bad match for this scenario, whether refilling is
worked around or not. We can probably find a nicer solution with designated
areas / queues, which would be helpful for other cases as well, but it
might depend on the questions above.

-- 
Pavel Begunkov

