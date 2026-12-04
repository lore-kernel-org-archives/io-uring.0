Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351735;
	b=crxzUYMXAjFW1NlI75vyi4EV0JnEhq489j5BZ9r5wH8gCgq/vBrHuT3PWaKO65v9LMzy
	 r3NLjLF4zDHd2HORZDFcPmPqOMPTQAopfylIL/ULPFDKtCSmaS9QlyOeu4Vji1nEl7WuO
	 E4IgbOoA8P4qIcrKBELPZWbMYqHMQTGykRCb3O67JC2Pc2xNH39wofIzZ258ynfiysWw2
	 BkxtczW9ebhOKBUX3r2IiSd+zExC2uCmiYjP+rNUk7j09Mq0Q1k3UlzIIv/0n4sLdoZV6
	 iVy3xi6pYEW8Iue0pNnB/Ex/wFERhcDrVnOlG686Nw+n6n3+WFW5rlNOPe/FZujGueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351735;
	h=DMARC-Filter:DKIM-Signature:From:Content-Transfer-Encoding:
	 Message-Id:User-Agent:X-Original-From:Content-Type:References:
	 X-Lms-Return-Path:Date:Cc:Subject:Mime-Version:Content-Language:
	 In-Reply-To:To;
	bh=j25ZnPA2yqW6cQ+TP3xBzLd3zxT6jTmWZgWCAkE0cHA=;
	b=Ch6cWBoqluewMah59YiAZeLpig8Xoak9F16GK0QFY/4bIDqtf0qa8BBqjqvXtwRwdjf9
	 y6ee6B5U9DjuLFmzT59RfMchjANzcaE+lnpAo+Kvw+CRbYPKB4ZuNqbNNsTAi0BZb76ix
	 KZ0uvmU0gewpf3kVA4TC8+nDKQUSuNaazAQAxZ2/ENgW09yPJW5MYn7XTq3WuQn/ttjmr
	 twlhAs3sN2Xtc2K3/NYg9orYzUSAzWnin+B2tAJ91UkkatlcBer9hlKphkXtFZ9O6UKfA
	 bkajmZHMmNcq9+6weiz88jpuDWqaDyt0oY1x/BrXI6idec62IgnUBITcuNhNaLcJsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=QiSi7p1h;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E63606A322
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 02:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=QiSi7p1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796351728; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=j25ZnPA2yqW6cQ+TP3xBzLd3zxT6jTmWZgWCAkE0cHA=;
 b=QiSi7p1hJvqarqsDCHWNUqDkMQ17qN1Wilc+mnyKTbEcEdUJRCyUZ4L/YgGrvppzW4+WiF
 t7kxLICik0Gv0gdP4pRC3jRgC4hbFC8ifBVX7kVdBIuJxG06/w4q6UiS6jteXZqyBON0ai
 jlHr2KL407DJCOK+/TrDnBHBWbHGXyALYnpCBmnz9zRz2P/9vIGz5Pvu715nfOOYSuJiy0
 ENMJgfJbd+BlZT99M/jfjQLXlmuTqWx+Qv2Ogngt0WAwmwV81xJmERX8pVYYQc9lqtKUwn
 TboAQIojoALbqyn5Hg10AmFNEW31X8vN0nNS/QXzQjlnrxhOyerXwseejB6ZPQ==
From: "Diangang Li" <lidiangang@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <e2d9424d-37a3-4d31-85d9-141e93fb0504@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset=UTF-8
References: <20261130072837.4191677-1-diangangli@gmail.com> <20261130072837.4191677-2-diangangli@gmail.com> <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
X-Lms-Return-Path: <lba+26b1226ee+671451+vger.kernel.org+lidiangang@bytedance.com>
Date: Fri, 4 Dec 2026 10:35:15 +0800
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is missing
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Language: en-US
In-Reply-To: <bd9b1fc4-a3ec-4b2c-b041-fe3acd9efdf7@gmail.com>
To: "Pavel Begunkov" <asml.silence@gmail.com>, <axboe@kernel.dk>, 
	"Anuj Gupta" <anuj20.g@samsung.com>

On 2026/12/3 23:07, Pavel Begunkov wrote:
> On 11/30/26 07:28, Diangang Li wrote:
>> From: Diangang Li <lidiangang@bytedance.com>
>>
>> On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
>> available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
>> an RWF_NOWAIT request is punted to io-wq and can block instead of
>> completing with -EAGAIN.
>>
>> Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
>> directly from io-wq can still create the map in blocking mode.
> 
> I'm curious, are you using it for something with nowait? Async with
> nowait is a bit of a debatable topic, so I was wondering what's the
> use case.
> 

Hi Pavel,

No real use case yet, I just spotted this while reading the code and 
writing some tests. We're looking at io_uring dma-buf for GDS-like 
workloads, though we'd still need ext4 and nvme-rdma support before 
using it for real.

So it was just a consistency fix. Happy to keep it as-is, fold in Anuj's 
change for v2, or just drop this patch if you think it's not worth 
bothering with.

Thanks,
Diangang
