Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938913;
	b=mU5BPI9ggirJPKa70/eV1xXLX3PgerygNmO5tdKG3hqK/Kf4Py8GPc9Gk2k3QpIlINKQ
	 J7/B77znJXyvDSSun2ABuYYE9bYisHgO2JbuNCm9JdKtKAyk4KshVapWjeGKIv0WGgaFu
	 jY7IiY5bwJFOzrKIezwoxowHpBvDJQ3XjmhrG7ee1EYoemnGGohCS9723XInWPyqSixY1
	 HTIoa97cCiivjtf+Fg8QV8D8CdGVwtJ7WrOxqMN3OAqS6viUTWQq/5dAnddM6S5i+IyWc
	 Pf90qf7p7j0Tt1LWpc6h3/ZQLfDoHFZ5voA4alN/l3FNXd86st8RTOufHp/ei2ZKZDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
	b=ZQHIIg0KXAxQhbi3OvufYENcZ7RZL6Kvpaz7VReM1llLnx6DkiV1XulxYf910FXdqLnV
	 7dtcKpW3+WY/hauH7ZfT3ezttCCJztfr9tsQ7LmIIdupuQkD2sZq8kFcCE78Npa4OKpTT
	 xg5waQVgmraIL46hEVbQNBog57MV8Zxs1ZWFQV72KKzfTX6p3oZPNBDKZHprU0iKBpnAx
	 urnhnvaljHtiXuetHZRN7egsM85RVXu6etsuPqcG7Btzm7MkpeePmTROwXk+cjZ0VHV7n
	 UcQJffXJhx/6BNdIRGJercVVEER2dW/Kmm4Qch8GeqgOR0s0Cn4qb8SicVuaiv5pOxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4F0606A31A
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 21:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3708a12.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:41:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938911; cv=none;
        d=google.com; s=arc-20260327;
        b=jPp49IINyl4PY2uDWky645qdm/Gll3O/o4/hGgnr/7AygqMIUrwUNGn+0bi04sMe0B
         DsaeX0kdgoZTTuwQ/Wt5B28OKEIdke7Dq0kDBFtP6b2GGo8TBmDe8BaWkSczxhwzPxKF
         YhWKPAZZhxWDd9IRF3/c2H7CV0HcLqnAZfqmAzH/X7S2j5EzOXxupQVi5WfpoUgbHEq7
         KvOy5A+TO8UCJag8XEsX0m90WDeEf9VB2qvJy6ZKBYttEesLhNwbjgLpmK3GD6QM/EOi
         vjy9/tcdEWLsks/kSjjvyt9yfuGy+N3EFP24S+tEv7y2n3KxfUBEakvErMj0KtP96MCo
         /9Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        fh=lTbpf8l8tmieBt+05TMpKH6Y8raoiWktKG2blZaiE9k=;
        b=T4QywiilpK1y4BhkWU0P/+eaxMEjR3iWgJGcMrIKZ3ACaD54b1Y7gdACJ7JcbiGbRo
         9LcNOd2mbyI9aS56QZk/Vkd86+H3T6Kyv1VZwoq6+nmbIQ+ECiLTO8dmZ/IHO3GiTx82
         ik1PA7M+5dq1KyrAoyyP5MQld/pSY1/cKlAXNPuA0ErT4PtsjZj8otyCKy2V51hbYunh
         6sCO7tQtW0/U/51Bc9ppQKbAsgAWKvHuQ1mAsoYDdHmeoZTJa3iB1yEh9gf20dycIAlY
         krfpqFDYwTBHSMpVj7XyzJyUpb6cU4lxJyPJ+6b5ZePiFqw8YwUyVPkILX/YYxnPjFkk
         EiSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938911; x=1797543711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=ZgygkWbRBoqcP7U7V8zook+XOB7HFJEZvrXgXD8LDhfv815n5K6OflbVrhtc0u5eUL
         13Vtn+tQEPAjP5wXPfUaweYhyPwdqDgE5C7G7QY71jZJzZGYGJM0+AJcJAQf6Rk/LKLS
         E1l2Ol5lX3e7TNZ0aO1vdOV/c3u4W0wk9hxMiC83jmy8JyvsvcxWO69B2nD8nTaQcn7P
         IB39F6AQUj7AtPBGYZdG3Qcbj9Akqu9c9fvTJcW9ILPcQtX0pktmfvD8PmpAdvLd+2f8
         9YcZ2aeLXzQ/Pto3MVR1WVPNVZgk/jjDN+mjxahPEnhEaeBZvPhzxqsaaL81aJ9vGHeD
         AYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938911; x=1797543711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=YsW6yqDkuxPjVZDlDtdWGpzZ8xvMLzuPIT4EpwxSqnQboWfbFTYO3db2INejaQ1xPQ
         wkgWoXlJmPTOq2DJpb2IXXyofgyiQRpEOCqKtR5WDaQ/jh3y6/idX25LnVvMPCE50CSy
         rkyXxWWexWCJEdxpvzGg3Co3izxRYp5G2fVIdkWt+Agd7wzwjEXrN+ekUNCRcO5qxkFa
         R8xNzKyakGjmQTZ//va1igOX9/7LBEd8IQjijD7Y9BJu9FgJGDjnJHj60/wS3qTexdA9
         o9ifAAbOoX58SuYfJmCDneQMXggnZ7kNJ0VPx2TbW70SB5mVLhgixWAERCSkm6pEBO6M
         TdFw==
X-Forwarded-Encrypted: i=1; AL+hErHwo1YcmR4eQQJ3J2xdKtoDyc7jRACr1QnHOBIJ4+qQwiIPvEk1NeuIuVuOCnOzecrut0KP0ZEJEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDq1fjuvWbwrZEc4Gav1kAvPqQgalH1DYUR21s5bIfHvXRGoL2
	LfsP3Df0YO3MwQqQCWBTkiLZi3UU951/oWh2HHuQsS5C10RV4kcL8FQQ+Jst2qvNe6vEpIUumiY
	VFDBRE48zfwPnJ5RlIXDYIYriw8V0P47ispyoFEUm
X-Gm-Gg: AZFdTZcBAfrS9idJbow1MErqqw4DftOr/UHMy7K+E/DsGT1xYCNJiC2YWjOljM7i8Zn
	eRoT1JtGy9z/3ZzV+byzqREhXyGyQOVzZxugp+VekCU16jhC+9kJXFC5Eq+01aJ0U9KhsalmLci
	xZageLgCSiMwEB2FjhxCk+hxcEyF0lLGua9uWED2V6QG26ZPB1fmDmgZwXiV78avmHKUB9HBYHm
	i71DgVAriLXkJgkEemGQouFtcMkmLXCXL4hPbScjdvI6jH1ImTJYDhn7KPvjXTOUBYGPwGZ1AKn
	nwo641hcacaJvw9nUKqgN+dsPQbOziaspqxj8DYbP0/89vJAxtt5XsxtdIh6dOtaDSI3qfCtCxX
	IOSw27svk2zJ3K8KSfk5Q6e9HwODjxstsdCXPuTHJtpHrehPzNGY9C6ZWPIeGei+XK2OxlFu7rs
	OD7M6UBH6NpdsVwQc4eG1JycAjNfzfGm5utYyJUuMqiSf3pJGb8HgQ0o6xGlirUGdK78CfQg==
X-Received: by 2002:a05:6402:2387:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c17baaf704mr11391a12.11.1796938910576; Thu, 10 Dec 2026
 13:41:50 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-4-almasrymina@google.com> <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
In-Reply-To: <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:41:39 -0800
X-Gm-Features: Aa3M54oabIsS9GgUQbXah7XcrdKCt-EBjBMzuDe0GxjRSInyhG95DeJOrdZgDoc
Message-ID: <CAHS8izNkQVLAY5rvYJogdZJr=8sx5xC-69Br7ad09TVS-JT6iQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 3/6] net: devmem: resolve leased RX queues to
 physical device on bind
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:38 AM Dragos Tatulea <dtatulea@nvidia.com> wrote:
>
> Could this patch be split in smaller parts?

Sorry I don't see how to do it. Most of the patch is adding the 1
helper and integrating it. I don't see how to split the helper and/or
not hit the -Wunused-function warning. Do you have a concrete
suggestion?

But I can slim down the diff here per your comments below.

> > +                   net_devmem_dmabuf_binding_unmap(binding);
> > +                   WRITE_ONCE(binding->dev, NULL);
> > +           }
> >     }
> This is a big diff. If you'd use if (!READ_ONCE(...)) goto out it would slim things down.

Good call, will switch to `if (!READ_ONCE(binding->dev)) goto out;` in v6.

> > +           *phys_bitmap_out = rxq_bitmap;
> > +           return 0;
> > +   }
> > +
> Could this loop be folded in the code below? It would yield simpler
> code. Also in the caller (no need for a check when freeing phys_bitmap).

Folding the two loops is awkward because the non-leasee and leasee
paths check opposite conditions on rxq->lease (non-leasee rejects any
leased-out queue and returns without locking or allocating; leasee
requires every queue to be leased to the same phys_dev, then acquires
netdev_lock_if_alive(phys_dev) and builds the physical bitmap.
