Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733469;
	b=wtIXPaQr0aG92NywqxtDp8wIyrOxZjK0dG4iBKiMO5FMhaP6jY41myGNL8OJUghaIxfD
	 wJw+u3NohyUe9nw0HpuDKLNx2099zK3goEAtonaBrDUEI5/ODBSrGjiFwHfeAVr9/aNla
	 2427JfB89vQ7TkeEPYQlVpFqC76e1wzfFbY+/Bv+on7qQaVxTnFBP9rgkmNrRk57jU3Y6
	 SdfQ9GX9pKoi2g+herTAZTTeNVHnsU1CbrGCW6RDVxskRODiTbTEwBB4lBdBEoGpeZZu8
	 Z1OHESo+83dSO3WUgu0Aj2nbUFnDrpbAwvKLdlu1xNCBc5fA2W5T8nHRjSVf0EKapNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BdFGPQ7mxctwVOyBXOAU/1dJdqtZGj/oeO2Q83Ed5ik=;
	b=z/L+hjoKLQw8didzmnsOoZok7C5SwRq3xARfyqjkQ6wFv9uRKHJ/wo4gVcqsmidE5MGO
	 3PS2Gg2C7qTFChCmWDYHsubL1/dlVTzucHWXULcn6B5q6KMxpLFnypDmQFW7fIQWNWeHa
	 mkp2AqE8784nvs4+FeI5f7zEcTYabCRabgnFeWasYQWKPDt109d3P5AjBf/r4njq8YzDp
	 qKQT2v2ozgGsVfJqljwlTXqDsiLI2laYR7VvdAT9/K6R+NjW7cra1Q0/V19ZFwQALlJRz
	 SPig63kG9rmA2VoDPUTDsXZ0qIei3BPkDXT4zIQpCuI6BbKd+o4k9yMC3zpasqfKkpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jgojL5HY;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CFE606A31D
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 12:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jgojL5HY
X-Envelope-To: io-uring@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EuXR5vt+C0zfkGpnxWtI9X2smFc44ryn9qmSzdHdzNo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796733465; v=1; x=1797338265;
 b=jgojL5HYA0TMcdfxYEraitKOeOqYu6Bz0Cn+ScMZHPPxGqmedlHDOElXzshb+LveTpBGCejL
 A4Rr0Y4BcJOJoBk9Ub2WbruucbOZ2skvFfVw+Uf3rRcA/b6u+VkHofeiN3FCmrGdgYBKp5nCDPX
 7kUDROTIzuqXne56M76j84Oc=
X-Envelope-To: io-uring@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 725fa6cce1589db0;
	Tue, 08 Dec 2026 12:37:45 +0000
X-Mizu-Trace-ID: 725fa6cce1589db0
X-Migadu-Flow: FLOW_OUT
Message-ID: <893670e0-b2aa-4c1c-8478-5dc2d491e155@linux.dev>
Date: Tue, 8 Dec 2026 20:37:41 +0800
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
Cc: cui.tao@linux.dev, io-uring@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Caleb Sander Mateos
 <csander@purestorage.com>, Josef Bacik <josef@toxicpanda.com>,
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, cuitao@kylinos.cn
Subject: Re: [PATCH v2 2/2] io_uring: account the remaining per-object
 allocations to memcg
To: Jens Axboe <axboe@kernel.dk>
References: <20261207083100.467469-1-cui.tao@linux.dev>
 <20261207083100.467469-3-cui.tao@linux.dev>
 <06f2f1a8-aa6a-4a5c-9529-05b0069b8331@kernel.dk>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <06f2f1a8-aa6a-4a5c-9529-05b0069b8331@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Jens,

在 2026/12/8 01:51, Jens Axboe 写道:
> On 12/7/26 1:31 AM, Tao Cui wrote:
>> diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
>> index b51cdf8178fc..9b812549d3fd 100644
>> --- a/io_uring/rsrc.c
>> +++ b/io_uring/rsrc.c
>> @@ -839,7 +839,8 @@ static bool io_coalesce_buffer(struct page ***pages, int *nr_pages,
>>  	unsigned i, j;
>>  
>>  	/* Store head pages only*/
>> -	new_array = kvmalloc_objs(struct page *, nr_folios);
>> +	new_array = kvmalloc_objs(struct page *, nr_folios,
>> +				  GFP_KERNEL_ACCOUNT);
>>  	if (!new_array)
>>  		return false;
>>  
> 
> I think this one is a case of not even looking at the scope of the
> function, this array literally lives for a single loop iteration, it's
> not persistent. When you use an LLM to generate a patch or patches, at
> least look over the output before sending it.
> 

You're right.  I missed the unconditional kvfree(pages) at the done
label of io_sqe_buffer_register(), so the coalesced array only lives
during the registration setup， the registered buffer keeps the page
references through the bvecs, not this temporary array.

Thanks,
Tao

