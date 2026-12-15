Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378420;
	b=KV2kVgV4+/VsOSgQO9rDmlXB4FPLTGabYqfpwcCU2/qQ/Dsj5P6WBYuNEE0EbG6qcYrZ
	 Un00koBWtmrz/mFjkpmoFLPXgJ2evWrZPaBOnA4+lAJwLpZEiSjYgNw54Z6aYSm3ZFteP
	 1PJ0sR4rn30/Bu/9eB42DSaDuiplttVyNBF98rmIQ+TaWQXUgHS9jVOuHmpHqJQfX1in9
	 wYsUOI2ky4aOtAE6jfuwhu+lux59W9i5LSuVrP3uwTOq4v0wvgGnmq7MtDfe5ZL1AQZDP
	 0xdqG2cAEKrGmiuiZXMgLV6GxrjTyneIl0lOl64qAIvQ3iWrnNfCbbG5SFDAlSaHeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utrR3jbrnMh6BJdfkaZAkvpB+DAI+LHBESNZV7qO9gE=;
	b=2rOYR+qdC/RCxDtt3lvx3O5kSTm5O15j8RcOr95hhpzfES+n1TD8SBIzmOdMhSIbPwbs
	 HkidXA3NJ4qGtal+XKqZIyxk6BtNFs0iLDkrinr/1qxF7q/UrT52PnSQsV8MQeVcglqky
	 AB/n12jE2MZ6dke7OOBCQh0n0K/qtkoJm1J2SOASlmnwEZIf4uL7bw9oFoAlhI33EqRia
	 wJQ6XImnbGFUzJ6ZLjhhUUTWDu9NWW2NzNrfzwUvxJnzGfOLaQoPJOdKIasi3NFqMJMxg
	 rdPjIxusHs7jDR1/9LqvhQ+2mQ1lmfdxPuy3bRddKFq9fCuzNXg9m9gJPIQIlO5py2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqhRmSLe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86421606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86421606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqhRmSLe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2162578eec.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378419; x=1797983219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utrR3jbrnMh6BJdfkaZAkvpB+DAI+LHBESNZV7qO9gE=;
        b=yqhRmSLecpDJizvN6F7FVd3Yi5fN91x0BQ5lX9kch4xpA9h59ofAQRUqdRnSELmnyD
         fAz13qbXvm0LG4Eybk+B8Va6LUj5+15bhxjoLwrtHf0FOIL4Cyo1XVbGSdg5BrmsuwSr
         RTkLCuBCCnC7Hj+T/e6KHMKu7dDXtchGFSqe424yGl9KcS+mggHsMINhAWHHu1ecRJvL
         Sh4qm+bEFuCYOjZmOhNurPptxnR8/UDeJCITA1Lqw9MqRP+B1vRUmkqjtQHw09hTyjXG
         FhY0VVnEwaUJR/XHSNaC1FJ5vv0rRkuhhwSy9DeHTShXGdYk2KOkYmjCkHoT6x7BhF8l
         Ypzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378419; x=1797983219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utrR3jbrnMh6BJdfkaZAkvpB+DAI+LHBESNZV7qO9gE=;
        b=0UxeoVWKOa9oFgpI06Oiu3eoU2XoTmFnH9ejdwot8ub/aQKv4h/Q4JIcB7cHDWKw1e
         W4j0MbUf7Cem6/7JAUabOQsfsTGzRQzQgZCqCzl5jAi5p6lDy07Fjk1sw8DGyDnICgME
         uvQfZeoUgiY4hXhXhDa87Rp9vFo15x3sjaHa36d/RZ0h58P7PKHfMAC4lH7MgBRAd1Mx
         NDdulK7qeO9WBeHpcjTeKdACdygiSBjatRA3csjdrjQ//vcL1AxyOrRysxbX6Znuj888
         drqj7gAM5UekWQ2K4RKQgASIiXr1RFGufXdVBG0eeuE1T+iQFbXlhSlaSajFMzOveo08
         m1MQ==
X-Forwarded-Encrypted: i=1; AL+hErHBLglMrrZtIMWOlfDYErUsejw7IRvMgkVEpxmLAlEkObuW6R9ftDqEGRsExUQNUhqVGZxr6aVnuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRHCCahD4Jp1yqyHl3c6GgjdxQX6RHbrsVQ3BvG/jx9ajNRWD/
	U2Am/UpSNSP+csKC7n49h87weVG4OCRdeNzNKDK5UPKjeyAwzJtwIGmh
X-Gm-Gg: AZFdTZci+uiLxrENV660Idw/bkel5mNCdsGOEfwo0bbPz1I6fCnzBxq9nuKRGRKgmz7
	E0d9DO6z307Jky0gRGtsoTyzieFGzZW4hD/Z1h54/+aSE//nOm/CdCnvqBmV3A7vdtmUPN0tO0h
	gqTPWClrWzXPQRbYe4SD6tlJsJ3bdHggW3ak4cFonMgfbX5rxxQAqblHkEeu3I64PK+AKRjgWlB
	G/CC7I2r8uNh9i1JQj/VKMCS8XRlT8B4/cNmmIwBLCCnwbTDoB539JYdYXl+M2ug3E1C9b+xeq8
	Cstmlq3TrazQutDZnK5TALDdSBEs3Nk8DZcz1jJO+ytHgxMJzxBE/NtvftyjWdN0C/yyzfJEV36
	swlLUdxU69thiBzqpsogoNRfOUMyBSauCNkPEPuiUpalwDZjtaCLn8QKkflBst3u4OkxPM4Mcxx
	UW0QtLG7ska57I2RfCJ94RyEQDkrO9HspQnwVUn+qT3qKMb+M6I+HfmgS0wNORhbycFgLF6hIpw
	5e8e5qnbRP7UpdB8MqOXKW4ly79xDt3/Gt7TI0DNXacXv1nAcYkYn0eXCV/SSdaewczt0LOFJ/7
	v2FdMwEYO8B6uViKZLO4MSm91Bk0f7+T/VLX2T+PqwzADnqX/lS09wr2XpQk/vwoMhNUxQKn58j
	t2dgd2lSLGwzH5MnDk/1POuuFniB7P6YYJPS1N72RPMbesXlyv+evyCQudc+i8cueYDo3gOjU2F
	OWVk/z+J52J9WhqI5aHC6Y2jdfLeV3uGAIicsXE+TH5VGsSHXJuEQ3typOPRYf6DeBZI/2nHZNQ
	KQuc+BGXYQ+mdopSNkKiGNwUgV74j66GPoKXovYjnwCPuKBgp+J53jBvjqcZnBsbhmxytXUOIMw
	W+ysX1JViBrDIgPs8P8aDWileN7evcO4Tyw=
X-Received: by 2002:a05:7300:8189:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38a53cf9a36mr1461557eec.0.1797378418559;
        Tue, 15 Dec 2026 15:46:58 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30316sm7991182eec.16.2026.12.15.15.46.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:46:57 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: Re: [RFC PATCH] io_uring/loop: add timeout support for BPF event loops
Date: Tue, 15 Dec 2026 15:46:56 -0800
Message-ID: <20261215234656.46160-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <f137f783-a338-4f14-97c8-410adac44b79@kernel.dk>
References: <20261127202501.14163-2-miolini@gmail.com> <f137f783-a338-4f14-97c8-410adac44b79@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> In io_cqring_wait() the absolute time is supplied by userspace, which
> reads its clock inside the namespace, so converting to host time is
> needed there. A loop_step program has bpf_ktime_get_ns() and
> bpf_ktime_get_boot_ns(), and both return host time. The natural way to
> build a deadline in the program is then off by the namespace offset:
>
> 	lp->flags = IOU_LOOP_F_TIMEOUT_ABS;
> 	lp->timeout_ns = bpf_ktime_get_ns() + 100 * NSEC_PER_MSEC;

Makes sense -- since the deadline comes from BPF helpers, it's already in
host time.

> That bears on the first open question in the posting (persist vs
> reset): as it stands a relative value only gives an idle timeout, and
> a program that wants a real deadline has to use the absolute form.
> Would it be simpler to support only absolute time, like min_wait and
> the timeout are handled internally in io_cqring_wait()?

Agreed, absolute-only is cleaner and avoids re-arming ambiguity across
early wakeups. Dropped relative timeouts, IOU_LOOP_F_TIMEOUT_ABS, and
timens_ktime_to_host() in v2 -- @timeout_ns is now always an absolute
host-time deadline (0 disables).

Thanks,
Artem
