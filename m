Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833876;
	b=XRjNhP3Y9sf/1NVQNvcbg3yJXXHiXy6rrHgfSdXNEYfKHYNQyKX0e8/X3TVhZNm9Ln9B
	 Y6hHNc15XhP76oanhiX+P3DDiHB8IpLy1c9vn+HBbHwZ8Ieu8vDJKTtlYP1IUv++aUG6A
	 tBCQk+5krbfQA+qxcATU+VldZkCfZna3gWlz8XyK6UPsCKI+tXeStwm0M/6aU8GSZQUbc
	 p/CAcZdJcNwzwNW2UWx4CYm6zynvPdyzkdB0NWPBxPlnqsxdJxW7fVeezyID+bfcvujz9
	 2U4V6EBKZMCUeEuWaCNR+DUhxsTL6AyZeP9u6ROGjPO+TADlxDRe3SlbHXh6C+SDp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
	b=O5zuJhAN+qr2+Ku7fh0OIQMPemzBnSnXztBFWzottdrtcsbFFpTIygG5Ss7X+uCgwk8o
	 mNj5eQmmDkZZudfjheup/Xsh5uOqoCaG2tJa5Ibg218dXD3vvlCnQcQ3hNURdYOBZ7QhF
	 VS4Qpg73FJiaLLR1HqGDwPYrvGFWdphjcn0A28y/+36TTohobg/JwrANwAs9/o38Eh+kw
	 cTd0wLhBUwHZ7fxagyrhSnH9LF655RYutAw6ztzTs5aHc/fiEULedSIbCu1wfjnJSKFk9
	 pQE1Y2yT6yotsBWHbYi22U/afaViZCqmkpF1721TEz0KXh4RRsAgf6kSrVd5a8FlgOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfhSjNY2;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7CE606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfhSjNY2
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8688eee9e57so781919a34.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833875; x=1799438675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
        b=PfhSjNY2g39B/oN350ktrAU7m4OKDboabRxzeU3r9n35F8NYavwes/xPVYtKMiEhb6
         9GXdm6qXnGbA6rAqgUNVVfeUf3Wazl+5f7r73YR2RaOszNaMYlNu40eOWzT0NSk9/pVJ
         ZpaxbYDcvCfLG5BMXkzxuVd61C8QaJBdH1rNMOTfKpKgmKU1LE7SBloBLlW1EMBF3glC
         sEoZZmDhSWFmIRUe+frh3N83+7ueDikHNroMOpCpmaVJ0W43Tpn2rco7QNf6P8wyt0+8
         WBwT2hRyAQbJF86Vfft0wv0r2XgL+f6fzqa6NOZstHO602urYLZf1muwf8dV7BfgoBDP
         Toag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833875; x=1799438675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0SyTYmL+NJiaOH4P7SsLgNpOHommaAyZHeN6KgI57M=;
        b=GzanHDtnwteiAt07AJEZRx7j5B4pLCGYMNXTQo9cG6r7qGw9FohMGjDiwR1XJdExc0
         geGk+vZgEYZtPS61HXQwhR0duh/gvw6aqLmMmw7u/5DpWgP8/MMY+fMeLNElo25lYsPF
         NBU86DIhovrKHx9k/gsyHDtb52817O5Yc35JhFmbyJxd+I494j73ncVaREi7OCmy93Yn
         Gk4eLJN7DbpOsBOSWC2rZGDXBdIyokRL1KM84zYtDlKQSxXR2//f1rNq9/f2fYi/9sy4
         wIPau2GoX3QMmVFudzRndo5Ao5zHg8Gzq4+nBBuo1CDDMFqGB3j6nbJ7rNrqtWcuiOR+
         XKQw==
X-Gm-Message-State: AB4q+uE2+IgDvWe3DVv+VXRU3+5UVzWxKIodmaLPR+MaD6ON33P21zdY
	GruoM1vYsSb2grdGpSSqUVOE6vhxDUfDLYpTHg13LlyZcYlE63kCFqLjW7OBL23VUHb3k8cIwDD
	0wUSJI0E=
X-Gm-Gg: AZFdTZew7QObGhTS66UffDK9vWAPDv4L0qQrD3rjLvkIsw9mzevPiB5Cd6FJt+chJiC
	Os+Em+uRCusY/EKbEmxUrUsfQSAOmIu3204JKfOU89OPSZ99R2+RYzUrk3CVRP7Cf2MbCyMRRK2
	ufb81ZuI2iAxJQBq7WjL9ulb87w9AquWcGtL/YU4X9y7DuebUlJr/j6X+zTxzyqvxztCxOGdVnK
	/oSCXrpniCqPXfPN0/Nxxxd7wEf3TOdZrkHrTGUZRjfE62d07w6caIdN4ajEreounxklGdUanVe
	vsRVVxQgWCxHqAe4G2gHjDdDgrGF6aJAdUsxvlqUSQNd9/fyK23tq18OF3wgVwCdErlw66kEAsW
	BYJjYsVVWGVyrihdRDj+0Ohlrm4/IMQXYtfiHyuuTpkx3jjsqaqNEH7fu+c4OwkcDEsdH7h2jje
	5yMf0EE/Pa/hyz8tWTeGA2dlSTQJG3kfHmW4kN7nGHdk1/Bk60GAY8xxCoYYAjGOAzs7tHxrJsr
	4/Ntw9c/FUcNpKPekkkdHO502KAdacEwfOkGoozDFneceZ3kOhN2FbqU2fsw8uHShbQMsoin6DW
	IyryoVnAlsV6RXoXwG0Tf90IN6yuPgDFb2FiDeX+O9OrHWzI7O6UxTGu6pxvtH+5Iv/Y1XMxmvW
	Ma0y4nhcLV0sj1uwdJeTZ+yp2wokyDNQ9jyxY8jsMdBGa5/jt42S6xXkOgk/UZ+0SkpeKIcjgMS
	PvDIw=
X-Received: by 2002:a05:6830:44a6:b0:866:58b0:e6bb with SMTP id 46e09a7af769-8668405b402mr27490688a34.27.1798833875000;
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 13/18] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:04:05 +0000
Message-ID: <20270101200410.2880912-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 39967e4734eb..5146439772e2 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -241,6 +241,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -303,8 +316,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

