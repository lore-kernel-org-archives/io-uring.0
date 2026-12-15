Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353032;
	b=4EPQE7v7eBl967X/g/hyX4FctrZbtyqwJ0dNPrYEsPR5PBYl3qtLPHuci57b8rGYy9lz
	 dunupX7eTR8T7UB4sMXzq6qZ1RIGbracIrje6aBqSVuOrlKBnt/zK3+UYgu6oFWrzZ7d0
	 As+w3h3w1QnU+Q7guR89hGlWI0WSrlNo+EqEcaBirsInbJw5EIZV0QqKnnibyDNvVKFHp
	 Sbw+ON5QRxFzLlus/DQjjKaVkt8fs2635G2kA1UU9nV4Z/apX3coMvLcxNUlbHDqZzh8g
	 16UV3qGIzqhdxQ4yUjID3QWRrEaCRigmavdPkh7T9odI/GQ9AQfrMtMRjNECAk5QQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
	b=XHXFuuyckQfgjmCxZhSS9xhkoRUafLc7kvuKMN/XTcOKl11ZDg+ZWdx6+zAVeZwnnaRK
	 ST45xIS1VriURwHO8lD/IlDGdaB9Z639t/M6QGg/Afo4P7WUxg3hYA8sJ6Un6uQDKymPb
	 B7au8Hd9m98J9s0E99S2I7dQkL0QPyJJj3SCeXxsRFkUtPX3eIoy45220s3tI0I6n9Tgc
	 D2UlU8kHYbBesrYf3q2AFc/+R8mmkAsVFQ0pCFWqrQ1yoLE0fixP2zrff4vgJ6a4O/l+J
	 +zEPKjmhkN5fRiVBaFHfldBuAX+e9U4j3LkMrT5vupPnKmULASy6Y5rVJ2Mn2QzSS9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aBeCuKg/";
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF29606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBeCuKg/
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso258183241.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 08:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353031; x=1797957831; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=aBeCuKg/1Raye8cNhwQHFw9C5YIeX7XUpKl+GNPyt/PYhzaM8y26jM8WXqNf1a4Nlo
         GWtPS3w/gSQZVNCornWdtZNY/kLLga4EyrqYhlZztOpZtjOgwjObLTf6d+d5QLHKZkBN
         /VEay4qdPzHWGhsdi8Rqus9qcPePz3SvxcGkQOqsKIpIYQmA1+i3oFRGMuKxFfzSmJi9
         RlC91HEPLA50AyaXZk65rfBsrE+6ZFPRNMitb7QovRtaARL2wMsPAczRanvK/gUeWthb
         wdIh63AY90AEVxOpbYQuatOaOJstOX3M92eFWqosnmzxRao9cjaQPOiyEjpkxViXAHTe
         WfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353031; x=1797957831;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=IglR0hiKwq+eWQVRG1ndKyOt5cyShJik/s3fJla6chiDGLDWupXyxmTzT7X9r9Dnp0
         UzDO6Ds6/HmybnkZnC1L61h176r21a8V+s0bkggeHCMovbm4M+NZne3WeoJAPzfhceXV
         FPuVJe+kyROahppApKUsmigbjm5gYGYmnateMikc6kKD6Xr23HHvwWRXJY9AVCf3OMH4
         9xtzJ1k6vo+0oXNrYTxoI/wVzyWLYwwOWSQbjhV4PIYQBNNadXqCBzexyC2Mxf0Vg9dW
         Ia4ok/wIxZJseAH5AP+aDwhJOT+uQwHZf0eSmLSDfOPRlwfF0GxsCVz9QBQOpw/+riLV
         m1tQ==
X-Forwarded-Encrypted: i=1; AL+hErHLaDPt4Nsrfai3ijy7l7Fel7c1z3UObQf06tVxDuPpnM56OM2b5Vn74YpHlw3PCbGo4FX/5jYSOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdeA9gRV4SQUiLb7eUvMmoQM3ZZAeSh6+400Od+cu7aWh/px7P
	MtnqSmGXeBtBBVQ6IqbNd83Ij1YLmCCCM51/cJp1nnngJu6bZn4IgU24
X-Gm-Gg: AZFdTZf4Gt1gfm2LP/Tk9Coc7odVnneBHE8d354aUkkGL/YOR+tqRtR/uBiQtUmZAY1
	K0I47oRtB8wgSgMXYnjck83iG63GGodHjGkk5Q4nJQa3xlW+e3oE9W3AKmkuRe/fjAPuH1rqSHs
	+v+QoLXDfQkcBeuqDthdJdILr+m9TyRZ241P64Dn9zn+L/Lv1CbTbZmZJij9e3JIiSicH/+5KL6
	mWVM84AOTwzzFsYDBZmaq5Y1wpS8n7NLoyJJIFjwP9fbH4lYr7zxAD84K86DB1xFMqeU/D6xYbI
	e1nP5n1Z0wjKpWa3hqwshM40MtZOVn3y7lD8QK7QpGFxA/aD+uPlRrg3pA4+fRFqxZNzTdoKaKh
	/RIymt7cXu/w4iC2ktuINwKLE1DI1pEW2MGEWpUiOaeM7SFwWmhZj2A8fIJ9jDgnveze/vMa1f5
	gnTluGJ1HjyMrX28EaYTRvs5H0QAGxMDpDNLXlFO587s7r90cKUvi4qM3O9K8MKv1T5cuWtMEIi
	h7VI841IZqPwTyPlE2Vk0eRlA/brMq3I83nbZNxC3gQ4ALHmC5+3NrR6YP772hJeqcBWtGB9TW3
	MB6yt1xowO/FMuWzgI6B17MOM3l+6eGx0U6OW+sVs05HaTfRkd+tbGZ7MHmepr3Ui/5dQWqHV1m
	WJYZRNW194NmOtbvhLpZXpbwr2vOIqG+LDoI6sK9G8JLsZWR0YUmFJNw=
X-Received: by 2002:a05:6102:6c4:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbbf37475cmr1144900137.34.1797353031282;
        Tue, 15 Dec 2026 08:43:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f4asm875832137.6.2026.12.15.08.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:43:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:43:48 -0800
Message-Id: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Pavel Begunkov"
 <asml.silence@gmail.com>, <linux-api@vger.kernel.org>, "Christian Brauner"
 <brauner@kernel.org>, <bpf@vger.kernel.org>, "Shouvik Kar"
 <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context
 for SENDMSG and BIND
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Zixin Wang" <w1355457260@gmail.com>, <io-uring@vger.kernel.org>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
> That means a policy that constrains CONNECT destinations can be bypassed
> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
> by local address at all. The RFC patches extend the existing filter
> context to those opcodes.

I don't think we need this. cgroup-bpf does it today, for both io_uring
and syscalls:

  SEC("cgroup/sendmsg4")
  int sendmsg4(struct bpf_sock_addr *ctx)
  {
          return ctx->user_ip4 == allowed_ip;
  }

Same for cgroup/bind4 and cgroup/connect4.

With this series the task can still bypass the filter:

  request                               filter sees     kernel uses
  ------------------------------------  --------------  -----------
  sendmsg(2) to A                       nothing         A
  SEND or SEND_ZC with A in sqe->addr2  no address      A

> 4. Longer term, is extending per-opcode context the right direction, or
>    would you prefer a different model for opcodes whose arguments cannot
>    be safely or sufficiently exposed (e.g., paths, uring_cmd)?

imo it's not the right direction. Use bpf-lsm.
It has hooks for paths and uring_cmd.
