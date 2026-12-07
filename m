Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677768;
	b=aAEACYxDPN3eT38/MCffVoZ6lBBC/GO7xbfwDGt17bb3IUl1931o5rxwnwNDr8sB5y11
	 ijIEI3npQmnDREN5SILSCUVVqs2x88soq9kqHGvlG2zq3kGnoBnfofxuL4yzib236jRWZ
	 DgqSvCeBIbiI8XOiox881ngiaWVUP24TpnpaIzIZ1+tAsAtjHIuC3lyjl+CCAPMvDNWhD
	 5HLUdm7bNDmlAiJCd95TfzmZP9B4qIBhjzz0EB4gPR/1nw4FhJyvKo+reikJN9Gb3kwgj
	 4mn6oyL5amxXVxfVrHx8fjVpbrKFnazOQhPaDEFaK0ZCdVLPppqDmU2AKErYHwjoSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
	b=1OF0q0Z7KiUkC2AjGGqL9wqEYZZS4Zufvq4n493cMP4/6KYrA8F29h19PIdcEMa+f8e7
	 m2+jJ9B3dyJBz1qE2ohAvtNJ3O2TWUI3iJ2DHfR8lhnErZih6NqIFHj5TPQbReQKKhgpt
	 ZtS9TDiTBHRBl4zch/m2WUYpNUdfLBqtUU8k540AZiwLOnrP1HCEcNRJscZ61qo95I0md
	 mn2rVFdIoqe/mX+tRGbDymaGReXwvOrIvIvLtiuN0K8+BKOmevN8zDhr237NoNbusA7ZZ
	 71H77jTmg1oac3qIPxL6NCQFQZH8vCmM2GmVtYqE2BscaWwtBzOpii9J4EhAB5T7FLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B77606A32D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 21:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aA09cN2w
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8392115eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 13:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796677766; x=1797282566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=aA09cN2w69IMYhGAdRHafZy5yePEiwfJh2orYf97mRaieNkApeB1PU8qepZqj5Jwyv
         WbZcx2FEJgUhsbuOwSyUeYNdSSp0RqxBszYSkMG4zprUQBHjPBZbK617OMcj8HRufy3P
         yjFICA6lV/CMZgCZPXB95rlCxvXVjzNLnCM/WdUocNVcFtHUF09jUhCizVEnwiVzGFeC
         WnJLqeQytdp8R/HoKkuB1lnmJ4BNVD29hogp6rhcmdJtQ91pwQE2chl+itfWy4uOduxL
         mhaBJEthWDeR7m1CP0SFhtM0QP7gCGmXyjgx919eJGebTSPGYrtUBxwcX52ryd62DS4+
         1ljg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677766; x=1797282566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6DZ8kYLf+ikO710dp+zAFg3Y/+DYYOjExy6qVsXzEQ=;
        b=DfGmSd4FP0fdnLhc8sj9447jUfh3Ms6qpkGrPqS7YubRRZ1xsr8SjvGydGy/4Rgire
         al5RWA0qALMDO4n95SKpH9Vh3FoNX6h1rjOc5ws6alG/KNQ1g7PoJC4WBlEkVVE/FIJb
         CnR4lRIsRQ2jX4z00W4DBy3biSfsLCjdp3p2bql1o7H+9uavMIaHkbdvh69bf/arXMQV
         q7pbsaOUGmND89M1LtF/3z4ciwi0XCZq5oM02p7QZ5aaDZvcJQfo7r60OIxgk0aP3TBV
         YP7i/C/K9N7Noi0YX8I9o8dL1I0JXoHbSxlj1yMNZpias5D2VsKteP1Kkn0ae/KkqFNo
         aTgw==
X-Forwarded-Encrypted: i=1; AL+hErEPvxlY2Hk6G/uc8FC8ZwiObMVKaYuz1vof27JhClmRUqfXGPDLJLCEptqGxye2fmmZiquWQQ1Liw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHm31wcHDLn+c4Qq53LTUSvnMQO2ZUKocYTD40R02EU5zCWo14H
	22W+yDqgTq31Pcgc7yUjZH5d0eX0+kR6d/rOZdGnpN25sPpexEeICipAh4QeboUAkc8=
X-Gm-Gg: AZFdTZdknRGv4J0cTnTJEZLBefWD6G1DcvlGrgcc8hH4BdPWQfCPsN3DGBe/07w5N6Y
	ybMvEh4rRKnsoYcTBtzDpxd5+VeK4ANdZ4ll1vEpvzwVP5SM3fkJhbwnIDy6EDJN+V/b7uT5ab7
	+tgz+KgZwnWGUStn8VfLfJPhCW4vuyChS3IwaGQT0ISezckddCImqBuZfp86choMoUMUJxU4Z5i
	gAGZbL2PRwq7qKFIEI3MPRc+IE5Sl6kGWgPsRHBtALZA2pr0SSfB27lmCaxzECtwld2RPFzyREE
	vHRvrN+s8w6zl2nCIDuuOkTqfmwTmqjVngmQraP8XKxcDNwLKEKsyRw3GyUPzltQ3m/YF+ZI4p9
	6jQ5kR6e59qdeRuU1LWMOxSSWxaFKwMMh+zhenBk2LfVMHfGv2yJKpa2lXgkF7U9axc5X8F6gyq
	Evf7yG0TW8r3IAGjhtLfRH6lo6vkz82BNIJVjxFFc1dZutI32iAVcVo1wmN1H1wiNf/LJv9RKv1
	a+eIzpUx++fTC9UPgVn+77iwOUdoY+/JmcoeXjvFz0UePoCe/VA+arztRQZWjietrUb9OJdIYqk
	RB9ZOMPGM6gUoMYT+3cS966sJjByvh4e+W2g5o6xEeWyEG6/Or065BX4DYmUV59BinmkJsUqPAA
	JaWfmg03JKVKxpb4fhb2G26jDD9ltRvFhIH2BpwPXk9D2V7s=
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr13169215eec.20.1796677766194;
        Mon, 07 Dec 2026 13:09:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm42092666eec.29.2026.12.07.13.09.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:09:25 -0800 (PST)
Message-ID: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
Date: Mon, 7 Dec 2026 14:09:24 -0700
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
To: dahankzter@gmail.com, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> +{
> +	struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
> +	struct file *out = sp->file_out;
> +	loff_t pos_in, pos_out;
> +	struct file *in;
> +	ssize_t ret;
> +
> +	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> +
> +	in = io_splice_get_file(req, issue_flags);
> +	if (!in) {
> +		ret = -EBADF;
> +		goto done;
> +	}
> +
> +	pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
> +	pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
> +
> +	ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
> +
> +	if (ret > 0) {
> +		if (sp->off_in == -1)
> +			in->f_pos = pos_in + ret;
> +		if (sp->off_out == -1)
> +			out->f_pos = pos_out + ret;
> +	}

Let's please _not_ touch f_pos at all, it doesn't make any sense for an
async API. Both conceptually, but also because it can race with other
users/writers of it.

And then the usual complaint on requiring io-wq to perform this, but
probably not a huge issue for something like this where you'd presumably
do larger copies.

-- 
Jens Axboe
