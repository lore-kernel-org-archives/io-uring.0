Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785925;
	b=qxzOdpCTU9rMcmI8caYbhZp1TnBVYHKqlLJ8H1V6JXxIC0R/sO0g9PT336AQPrEGnwg6
	 /4yNivLHZUZ2mTlIIAgFTNuU2Joo3XlzrhCMhSdCItzj1x5nfS/tB8SEgjbqlovog9Ai9
	 T5A3M1xm10DekUOjdBzE4+J04WYHSUK12HMjuHD6t2pYJVDv+OdeAFol0uqv37f3soWDl
	 mek5XjX31BROo+EM45eAmDSGJZs50kmklZdIsHnmgqpgUaZ1TIVfmqXjg3whjCN3239Ms
	 KoZR30O3Si+6bhyPymAVThKNLoZUQ3EcZdG/D5YvuXOye7eHELOg6DrKIgtCzAAe1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
	b=kbISDPitwSd94qxhxvbsHPlBXAZM1MioW1oobmsIDYKkawVhHAqL4ZurFFdvh8BepkZO
	 /DmYVKjJSrza15wc4iP/O2pZG5wgUoOG6/Rz7T76wkbGCRv/VrNmrzxLc+RAk5+LE7X0m
	 zAx8nULlP7oe3j9EJJOW2LhSb2wDTEnd4Gi3J51ZWDTcUZdHH+fxkLC73I7A1KmmSnBQO
	 9orUs8FNfYOlyYrIf1N8+3/suFtSecGsNLd4YxY+vxwUgG0yDakjW9cgwh18g5N3X+I1o
	 dEsbVDIbZofa/WiJRCa2RxSHDrgTocwZpOFuJUbRZn0Ze+vhJUOMiDh6iZTg/sNZdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED28F606A32D
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 03:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED28F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so582444eec.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 19:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796785924; x=1797390724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=xM7oQwNzdpP/qZXSNlm2jB+c4T0sY7/gbQWbOZLQTUBK7kUj5uh0QudiTTXsksiveY
         9RK8CFnEdOEqQYHz4cToXK8Nf7oxRQFB2rQe6BKUOy3tfLEBTTui90WD1A6jG+nR0kj9
         NIKbiTlOOnaR9qmDPi7TAdyupCAcj7yHnFHsu5l6HZlQWVb0rXbrFbF5W/bCeKV9rF7k
         JsMuIBni40PkBvrZSx4Hlg/x2RUTg/Hv7YwaWkyK28h1vN3P++KuZ6LRE9asifR82Tlh
         sPue53/KizJGCgcDZqUGBORt0FJDbdzzIMtnXPHw7/9ARX7ILZB0GG6JVmyl42BLepa0
         xrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785924; x=1797390724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=1w8o6IMnwP7ZLdNs+xTqx0m7h06wmqOwFIf9RtuD9NNFbk17Kl/KSArcsldIMAXQKB
         BLTYZ7OCc3PA4vfYMyIEOWtGGyl3qUR4lWLEvZaNSLjZ78YcjDHe5i3wFwqYR1TF7PXq
         5RZI6iD8SED7geC8azzG/p6kgKvJGopa1Xb04nKsCGQvMsjnpOH6vG8ffBJsTKnTIz7h
         5HTGPN6FogHRA1G8F6tNVK/O/nuJcmUvwUYz0yl2UxDyZjSa/RTiBoF9dN3E8q6vm7yF
         E5No8zyLr22AxOR5vIl4j0LHF92WUQ/e7Vq9f9C0nmRF3vAnZWQAM+jknC3tA5cpszv9
         wFHw==
X-Gm-Message-State: AB4q+uGoy2vCv0s3PXJ35LPoOPk3CtE7mqQsVfj7YA3GdjnBwjNMMAW3
	RW7tV2/UC4pA6gdbRKAj1OX8UxggnXleTSEVjs5usI0tVmFs6DECca3uSkv/T50CkV0=
X-Gm-Gg: AZFdTZcVumz+/hqENlpzJv6JMMf9ggFLzLMZP+PVr1hveARY5AMUbtCSS8Nm2Yyi/RP
	NpUOAeE4VbVzI6PvX5o/nOixVrxJYMNNUbJEpLoXJBXfSkOAgjwbUBlHju9Eo9JFUReeN898+AP
	Wy5umOQOBxI7bCdfGAkYt7lrmn6jYuGVD+UQeSFq+D++2kDqNvnbudQ9k5R59Zc/0B7OqGIATTR
	njMJnNnNZpHivVux8dh20FgCJzFn/OLmkKtri3wLKzZyHh+Zodedb26ACzYKpQchmem/rte3E2+
	uW6lqjp1cWd1nsNW5WcUc3zvlVktwIB7gC3x+EPGgvb2Yo3M8RlmnpiXgxtnY1CGqCmVu9laGTh
	sDaxDzTQ/ksxGH0d7NVRTW1f2l98ARIHvOtoxm0UqYZIypx4mrMVH7MPEFjtE/E2B73GSzQs+nj
	cm1AeM0Uf1q7xsKs6OKJehh3AzI9b/lE6tv14yddxTQg4qZ+8O/eH+JOg9kPLO+ZkleHVKrPH3o
	viCcyV09yXK/rw+EW0R3xs7ZI1aaBwiLVWUpLw3rKGiq4aEu1AxGujAeaGsbAZsjwwMLiGb7sJ7
	IDe+O9Z+94YmA/W3WdKVYcJGCyP7SnDu8ofs/wksrCU3cdFzY9mjx4ztKB0DSz8Ni9wMs8+AOlU
	mR/nDvyg1D/D/XMoLF8R9FmwaNYASsW3EqrzPpiOXLML5DXQ=
X-Received: by 2002:a05:7301:5091:b0:386:a93c:a637 with SMTP id 5a478bee46e88-389bc39d46amr1398833eec.34.1796785923925;
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2793342eec.13.2026.12.08.19.12.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Message-ID: <ebb10665-59e8-42bb-9ba2-7a9eba14b385@kernel.dk>
Date: Tue, 8 Dec 2026 20:12:02 -0700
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
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Henrik Johansson <dahankzter@gmail.com>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
 <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 12:07 AM, Henrik Johansson wrote:
> On Mon, Dec 7, 2026 at 10:09?PM Jens Axboe <axboe@kernel.dk> wrote:
>>
>> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
>>> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
>>> +{
>>> +     struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
>>> +     struct file *out = sp->file_out;
>>> +     loff_t pos_in, pos_out;
>>> +     struct file *in;
>>> +     ssize_t ret;
>>> +
>>> +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
>>> +
>>> +     in = io_splice_get_file(req, issue_flags);
>>> +     if (!in) {
>>> +             ret = -EBADF;
>>> +             goto done;
>>> +     }
>>> +
>>> +     pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
>>> +     pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
>>> +
>>> +     ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
>>> +
>>> +     if (ret > 0) {
>>> +             if (sp->off_in == -1)
>>> +                     in->f_pos = pos_in + ret;
>>> +             if (sp->off_out == -1)
>>> +                     out->f_pos = pos_out + ret;
>>> +     }
>>
>> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
>> async API. Both conceptually, but also because it can race with other
>> users/writers of it.
>>
>> And then the usual complaint on requiring io-wq to perform this, but
>> probably not a huge issue for something like this where you'd presumably
>> do larger copies.
>>
>> --
>> Jens Axboe
> Makes sense, I'll drop the f_pos handling completely and reject negative
> offsets with -EINVAL in prep.
> 
> Before I send a v3 (dropping RFC?), I wanted to ask you about the two
> small questions from the cover letter:
>     - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only

Yes, there's HARDLINK to not do that, and links need to rely on full
completion to not break the chain.

>     - keeping audit_skip = 1

Looks correct, don't see other calls doing the audit call.

-- 
Jens Axboe
