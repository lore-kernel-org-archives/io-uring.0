Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891907;
	b=dG16ksPmhoUNTcBf3uTCNURlAc6gMougpuuPd4DNlwcWsmc1C8mWN2BAI69lwpWDgnCz
	 MHncPAB7F0udS3PLnzpaathhSIVwSzIBqfnTesE5KFk9BLScOcdDhDHvZ01xNc5CtM9tJ
	 /yXDfEPB7zTy0q2bWtKjRmOnL/B+c42DhUyNtSBBjWJzFk5o3ZiWbeDZmbgC6ThvXK/83
	 hK8atjt33gq+tBhDjvZROt9XTG7ogh9UED7TyUrv2lx03A7qxG9eEr5BR2usNf+d+LIyy
	 ZZ2qMXP/O+c9OV6Ex5H6NJysfdtahPnJ2pDaoQc75o3lObQWjZaagEn2Tt95sLloD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
	b=Q1FVHwlzYkUDbu5okdg/0eaqgGGsc1GGCr9J1yrG1TW4PCLLAk++6pqhUqBxAYwVlCjt
	 UqqUNYm6c6YCDhg8YLKBjbut4RuCSmn7Ir0I2e4UoCkENzCt+1k3z9iVcJDjbwvP5Wt+D
	 +xw9Mvg6ZN3Gzvz1ulcwf1YG60Peg9wYC+owcBgMzcxIsVRlNfDINmkwvLZoCcaxYFyHi
	 eH+0TdID7U048MBx/Lr/hPF6zX7GXVx8agVaHnsEfJrnBx7W+jaCGVSMZalZbRD3gqDep
	 JE25RaZswRpmGwiCxNyZly/Nr8ubyrnX7nNeRpZzYqlTc/yfrlf5DsY9mbeMUR7J+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/jats8q";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C706606A31A
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 22:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C706606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/jats8q
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so1428725e9.2
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 14:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891905; x=1798496705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
        b=K/jats8qabZ0/A4CkwKQBtuL50r699KAgd0jfzhBlO/N+pSFIN+VdcPW3CJ9V0NsVR
         63S4Sb0T2ddlO4Xh1Y29myuOZ5n4FCfE9Klon54tLFqk1npOpuxBUEuiA5S6yyeOjCpo
         +51UpTr5m57zhaQW0y//Ss50aqupVMWsU8k6BRO4QZn3EEPGEmOm6OoxsDQnpvcycHJY
         dxmCXxs7d7zxyFgdtcIZ0S7avCdGOw9UyUeQ9Z6lBeNzKUHc/o9aKpJpl0DNi2vE8txy
         Av86ms9csMqJoGVKYuP1NeHCxlAg/aL1of3H9iMrm0xMHYKxXsiaydPoyTSyg+rRbGxZ
         qh7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891905; x=1798496705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ioyD3QSYS4JII91Mg3UUlzsEQ40tES8IRGYnYi+fFgE=;
        b=vPNKFfqC+MEfTK6Gn+qFOJ6M7thRWeqS5OPZVRyH6qUKr06F++V6T+GH2A5GIMo4QD
         5q5v+u1qSiv7YWEZFTNnOXgY7aZSIZuLR+ioWZgoT8ZmML1V5AH/FYk5+QbexbvV2AZH
         5Miz9kMUs9Vx0on0XKHZNFx6Omj+w5jMJh1OmEnAIjJwg+DjwFa3KRLszwn6MXsWOy5c
         DmJUfPKCvxraDLduCcibpWzuj5tD5NDnjrXcDA88WX2WTI5fP4Gb0pZEK/t951cswN7Q
         t0wqYp4h7KN69PN2pxxk5/hW7AnRrKThmnUQTpuM2B5k8v9tEjjU0ehNHVlRHrblU3Mi
         +roQ==
X-Gm-Message-State: AB4q+uEsQYBSnaC2dpSOqOOSQH/0XYWY3ePOOlEg4U6f8Mmwz8EII2i7
	pkL1NkdxtC9Bu4GVOdfRK0Qk92FTgnk4Y+yfw8XR9b55DrH/nUik1yFS
X-Gm-Gg: AZFdTZc8SibGiInE0aCncpCeJSB0X0nIa0gZbAB5pHQdNeWx9ZUf05FWKjO/hjP6xTy
	jd2BkL2mUIFTIFZUIvJH/Yd9zbUrn5wPeXuurRLdm7RzD2PqnEp1u32F/eopYW18x1zXTUAUqzQ
	vfUEMoJuCAZLxFROhOzYmPK4tIXr+gUnGa2aDLtKgaR1BzO8tlrXFcbrGilL2TxMVnTeqcNj2XG
	P2GiXGJjlXtbPNNgjlf2cyIs7eKiIqC0r4tU2qqq9XAMVK+3T8R+azrRerkZawcJhr5cjg0dbqW
	w1N57U1dyu+fNzeZdnJeJxOBK8Iplc1kTH5H1GsvmTvtqE1xXYfGWHnCSyZpp1Fc7MNLXXe4BnI
	iTqSbsKWc33hAWcL9Pxzv6G/FVfC22UkD0n8wRjzdhooPcBIzGd/e4AqTZjLfGIVjtAZZq3zJDJ
	rc50LYcmTPiqIlSxNC+nY0VQdGX3rOvr3qVFuKb/E4KLWfaNCqnhustmKdTIPIkLrEm7m1dKgUX
	f7JH3vHnb/wLke3AzvFe7Vw6//GSy2aFARz9DV6H+ipuUQFTfFcxeHiiWpU4yqaU79Cd4Q5SeC1
	I3vQsOZdaezHjOM9imLyy5fOVRFxNBm8BkGLBW0c+/2UbMCwtlUteeOaDcJFrZNYCVcZiamC3b8
	r6vf9ZYKXxFRupQOUkIc52/oj9LZb7tvcVsk1HzhhR0uKCTUGxIa7xSpPZKB/+a63zo/9c4q5BQ
	y91mIFefvRWKTlETfs70rOlm3UEUsBSVhuiLZ2d7rWGMtdcg==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr2774885e9.8.1797891904785;
        Mon, 21 Dec 2026 14:25:04 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm20701124f8f.9.2026.12.21.14.25.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:25:03 -0800 (PST)
Message-ID: <e394260c-3b1f-4597-b22e-3a3af7b6f207@gmail.com>
Date: Mon, 21 Dec 2026 22:24:59 +0000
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
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
To: Mina Almasry <almasrymina@google.com>
Cc: io-uring@vger.kernel.org, axboe@kernel.dk, netdev@vger.kernel.org
References: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
 <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAHS8izOsFoXbjZyQ1ypMwOL7Z5fJO8-WLzCdKYG2nq-eYdudxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mina,

On 12/4/26 22:03, Mina Almasry wrote:
> On Thu, 3 Dec 2026 12:38:24 +0000, Pavel Begunkov wrote:
>> dma-bufs follow different synchronisation rules comparing to normal
>> memory, the user accessing it must use proper API like
>> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
>> dma_sync_*() family of helpers.
>>
>> Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
>> ---
>>   io_uring/zcrx.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
>> index 21e042b3ccb9..ed5e81434bd9 100644
>> --- a/io_uring/zcrx.c
>> +++ b/io_uring/zcrx.c
>> @@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
>>        unsigned i, niov_size;
>>        dma_addr_t dma_addr;
>>
>> -     if (!dma_dev_need_sync(dev))
>> +     if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
>>                return;
> 
> Nit: checking `!pp->dma_sync` here instead of `!zcrx->kern_readable`
> would tie this directly to the page_pool flag set in io_pp_zc_init()

I thought about it, it didn't make much difference to me so I just
decided to rely on zcrx->kern_readable as the source of truth as
it's a single flag, but there might be multiple page pools. It
doesn't matter by the end of the day.

> (and pp->dma_sync is already in the same cacheline as pp->p.dev). Either
> way works today since io_zcrx_append_area() enforces all areas on an ifq
> match kern_readable, so fine as-is too.
> 
>>        niov_size = 1U << zcrx->niov_shift;
>>
>> @@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
>>        if (pp->p.dma_dir != DMA_FROM_DEVICE)
>>                return -EOPNOTSUPP;
>>
>> +     if (!ifq->kern_readable) {
>> +             pp->dma_sync_for_cpu = false;
>> +             pp->dma_sync = false;
>> +     }
> 
> Matches mp_dmabuf_devmem_init() and looks good to me.
> 
> Reviewed-by: Mina Almasry <almasrymina@google.com>

Thanks

-- 
Pavel Begunkov

