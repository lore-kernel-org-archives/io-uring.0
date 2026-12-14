Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257172;
	b=OUuroxJHKykNvUYcpzcIysrjWsoidB0XvY1IEXMPtV7rAKaikdLkbNifgF+WQcggiV6I
	 jy3r+NrHa6Uf3ASWrJv3gANHwH1n5s010NJvbb6CCzv/IVg+7rXxPCyu4Lo6ZnHL0XWlZ
	 K8H4mZggBw/DEwOD/QmSPB4VDIL0SSsimKl/yGz9oeI41im3F46VYNZb6bdbMXphumslb
	 J1OcdYwziZsg2+fKKk8OdhJeERlsxUDYlGZ/eZJB0NSslF1uF5UbP1Cg4SkYBtzybua3U
	 +rscJ0X5S7/sbQKCtY8XiiPy7Z5ge+FIxkcunXXncH4HDtRLLqT11Yl9VCRuOtm0SNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
	b=NTQ7kGTe8NMGaS7jcyx2ITBPx8fOeQ0y75ob+V1OsNKMlf1A5+OULmohYbAyt66HArtB
	 0ck05pQW7zeqrHWWOvwA9uA1Alm7UG0K0oJlFpQQ+sz1mx+vCt3/8fnsmUF/Esirjnucn
	 TpXCS4P0+KjU7uDAiw4N4Cei3gwyG/nvLt0ttCe1T3CRG6HMUrtyikQPFhp+raxReWxR9
	 obBwNXsv0e0JcqTGk+OuY4NU9WXchq/3FLlY8wYTKmWIUzJmJqSBfdqZEaOdF+jHz6d2z
	 hCyXvHyaZujGvj8davGDj4UEFB7V9Y6ubV9UeqMNCjKc0hstkQUP+PnsNygJnZIH/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OAq87Ya1;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A27606A327
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 14:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A27606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OAq87Ya1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso6315299eec.0
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 06:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797257169; x=1797861969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
        b=OAq87Ya1iQlaYCdv+TFQqRYWdKjKnyQrXKrBnriFzm5269G1Yh9OABTE0XV7is4Nkl
         wCsB4p52/QebgY4UANl963FdxgLkqRmOW9Hg4p9WJJC0T8IIg/D50rZuj9OdBc35wz7t
         eSt1JLvpDLpxSVmXyDoJq67knNdgbgIDFEnF+OdpBVux27Ie9OPkY4GlYjnUlsc4mGnv
         GHr4ZRIAH3o3sOZDrGfXZaEJVKDHrriKAg+2P9IAC7Z2MwKcnlO8LHsFmcedA22Im5EF
         9ZfpChSm+uUJ1dyoudNJ4UPq1gumihTppNr7IKNHfRPqcTE4xiBFawejcGSBpLx4fnLX
         /Q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257169; x=1797861969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
        b=bVXvje9dnIPEJetLzPQa0FBwMxmZ9FXXtco2ti/iXuQrCsVWonnN3CejW9IFyuWmq1
         2vmBiqzGesm9HgnqHWdIRhhnNeaGQS74cAqeqnc+z2/LZ2zDDsN6Dk8Z5huZ/ZgMjBYV
         0nV3ToXUWXZ0fqBbNzE8X15ui9kk+3ZLTaq8WrIA96ja0FttMBEhPoOwhp1yvcGlOAQv
         GgLOe2UbdsKxWVlAspgvpbNv8fe2qgdA538yKMqZWXOYcBMSK995E/G1A84Sks5MRSLS
         GIO2J/UgjYRRK8ylhobTNlE1wxbeqIFvkhjjARfGrYhKDHct39G7X4riJQrpD1iDqovf
         oKQQ==
X-Forwarded-Encrypted: i=1; AL+hErEqQTTcJDws7s4Q5vZfbsdV27zt877hfhbpuw/ugGKaIGt5WgPaHozWT2xE+Rz4zzAro/2Qqc9CRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvH1RL/WwnapL8m+AnwgxsYjVT6x1db/9jQaMOkMTwg+GvEaGa
	P0C1AarDlihsQNmo+oEM0tPvS6hr/ayHV5Gy4wnqdXlzk/QKEyRA3+C3ddiIrk7VxvPzMJ5d+wk
	RXUWjhdg=
X-Gm-Gg: AZFdTZfqKXedIMcRZGyU6cQbQvKa8anQmWVBcx0hXtyYeB8rQ68486EPL5SMB0Z91kl
	fZisfoW+na5fG0gXqMV6BDqf60JrCuX74P/bRSTH/VPHpBy/JMD52lK8S6QB6VW9iFYOQAI72SK
	pZB9Pt/id9nAo5ymdYExAFEYfwCTiLw12HjJLnRsmZRE9z9vRkyEVxTi22aSHSaXSXETac1q6t0
	+fUHr/sMOms42yhjTgN1H6JsjNFS0+5L6CW4eLO+URk019ghWbdt4iAE59XS356WPmpkdgzlbu/
	W6vChW40OUsUoSZkDA9YRWalmhWmlSHcKsrNmeudhr4iUwvxiYWlXwcsj9y20ewlKgLE7e8yByx
	fT+Mq0V36DvZ975zh9L01MIjOGeLmUoi4DDNfvM7A5N9flVQNCntaVSXgfIw/vzsfFwD4eiRLce
	25m8fRe3Z0aNflvZLaHU0Ps2zjejamP5T6he8YdKhl1leN3ICnmupYjGcRf6s9/fuJawh8MB44V
	RtWDqmuZecAzgbMoXXKeeozUL499OtwKIXFvDyMgTdGrEfPdOl1HvDIRy+TP7x4WgGzLBQhVNk/
	5u379VNrqGtUjvtJqsZw8F7c7/rbRPc7dMpzWVre7MutYZ4FH1gPH3+55rU5ENfT1LVaJPBWubf
	mssRqJVZDMa6Sk7U9AzgK6so3vSE9svFefE4qIKQRiSthnR2v
X-Received: by 2002:a05:7300:fd03:b0:386:95e7:8497 with SMTP id 5a478bee46e88-389f644dcb5mr8813900eec.28.1797257169125;
        Mon, 14 Dec 2026 06:06:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm30870019eec.10.2026.12.14.06.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:06:08 -0800 (PST)
Message-ID: <06ab693c-9446-4699-a7ad-5b101cfdffbc@kernel.dk>
Date: Mon, 14 Dec 2026 07:06:07 -0700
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
Subject: Re: [PATCH 6.1.y 0/1] io_uring fixes for 6.1-stable
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
References: <20261213220318.2619562-1-axboe@kernel.dk>
 <2026121432-herald-maker-bb31@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121432-herald-maker-bb31@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:06 AM, Greg KH wrote:
> On Sun, Dec 13, 2026 at 10:03:17PM +0000, Jens Axboe wrote:
>> Hi Greg,
>>
>> Here is 1 io_uring fix for 6.1-stable. It went to Linus in
>> io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
>> 'io_uring-7.4-20261210' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
>>
>> The patch applies on top of v6.1.194 plus queue-6.1 at stable-queue
>> commit 9b23eebc5a2d. It also applies to v6.1.194 alone.
>>
>> The patch needed no changes, it is the upstream commit as it is.
>>
>> Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
>> in KVM guests with PROVE_LOCKING on two kernels: v6.1.194, and v6.1.194
>> plus this patch and the io_uring patches in queue-6.1, except
>> "io_uring/io-wq: apply the current cpuset to new workers", which the
>> tested tree did not have. The patched kernel fails exactly the tests
>> that v6.1.194 fails (napi-test times out; cancel-fd-userdata,
>> io-wq-unused-exit, poll, poll-mshot-wake, send-zerocopy and timestamp
>> fail), all from the test environment. No WARNING, BUG, lockdep or KASAN
>> report in dmesg on either kernel. io_uring/ builds without warnings on
>> v6.1.194 plus all of queue-6.1 plus this patch.
>>
>> CVE assessment, by the io_uring maintainer:
>>
>> Should get a CVE:
>>   1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
>>       the SQPOLL loop
>>
>> Jens Axboe (1):
>>   io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
>>     loop
>>
>>  io_uring/sqpoll.c | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> -- 
>> 2.55.0
>>
>>
> 
> All patch queues now applied, thanks!

Thanks Greg!

-- 
Jens Axboe

