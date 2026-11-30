Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061193;
	b=v5ddS5gZAi4AB4xr+Se7Hprh8cco8++WKXbskA0QUPzQqSSufI0dwEvjyEuXoNjCYq3R
	 8eG88ZGQd/DpVLHGIe5+vYzTLe2s3/bha2GoLeW2+UqDrz7AgNRCTulVRKemP3hGVy7iD
	 iKlIEcOVLJUtdwzAFOz3vXTREBs/TWqDJDbyiyClV7li3qAA6INnlQK+WtDdodP6iSf/R
	 VglvIEAhyTJKaKbIghmEB3WhgKxis/+Ra/Ycxp1RDaL3qJulXT9bdqaIQ/nPHI03SDiM3
	 IMqeVNNVoKWaypD6DWnswZXQR5X0PF1iLqQ3Aui6UITblvi+cbf16TIaYMWNt+fpWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061193;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Z33u7nF6UYfSNVtTkkC6j6QgfM8Md41GozD/BS02Pdk=;
	b=dlv9aWJDBoSsuKM16miB0KNL+IldiQOcr8882Hv/5EEQAsY94yny7kmVWmvEk9F2GM23
	 MWsyOWYlGl7zYEu1sFfuhuVvUCIgoX0WL/BD7pGwcqzYavvv1Zmo1L88wIFwTzIuUn2ui
	 i5VGjq4UDE8voqnmnrydxLJRcauQ+q0JH7WBkEqs6ycy6czhUcJ6eH7VSn/b7XXq7kYDk
	 tbtGFWwso1zCgl+cCGl6BKvurZa52JG3jZtcJnZ27btN66OWy4dzgF+r32oQIZ0hCsiT9
	 kstuS5x3YvvZ3TezUX8AoPVX7XuphNBWn9DwbR+ZzLSxs3cYVQmwrs/jBnDAU2SoPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=32Qln86T;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270BA606A325
	for <outreachy@lists.linux.dev>; Mon, 30 Nov 2026 17:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=32Qln86T
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D8C97A890B;
	Mon, 30 Nov 2026 17:53:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 4DA4819;
	Mon, 30 Nov 2026 17:53:09 +0000 (UTC)
Date: Mon, 30 Nov 2026 12:53:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: pavankumaryalagada@gmail.com
Cc: outreachy@lists.linux.dev, julianbraha@gmail.com
Subject: Re: [PATCH v4] nfs: Only define atomic open tracepoints when NFSv4
 is enabled
Message-ID: <20261130125308.68e4dca4@gandalf.local.home>
In-Reply-To: <20261108154619.52359-1-pavankumaryalagada@gmail.com>
References: <20261108154619.52359-1-pavankumaryalagada@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: outreachy@lists.linux.dev
List-Id: <outreachy.lists.linux.dev>
List-Post: <mailto:outreachy@lists.linux.dev>
List-Help: <mailto:outreachy+help@lists.linux.dev>
List-Subscribe: <mailto:outreachy+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:outreachy+unsubscribe@lists.linux.dev>
List-Owner: <mailto:outreachy+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4DA4819
X-Stat-Signature: p69kuwbsnkbcfn5sg653ii9ysjpdm5w5
X-Rspamd-Server: rspamout02
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19sgJ6KfRieN3Z8qYwdtDntEJWblH2W+aQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Z33u7nF6UYfSNVtTkkC6j6QgfM8Md41GozD/BS02Pdk=; b=32Qln86T+ZTK/eBLDOVVl1b59VKevmmVzfuJGCwD9qjVIgGEFeN1nXuMyUHZhZk7GwC8gAldEgUocPAq4AmnfiQMlvPktd6zJDLW3wcB3wpLPUX9bQzHTXqCqwgKuoHacts2GMj3pS5+Dp5ovRL728+LLVTrOiQVrGf/RqBMJkw=
X-HE-Tag: 1796061189-876015
X-HE-Meta: U2FsdGVkX1/ymITTmJoeApqHGG9V6M/SxY5Lv++RGXZQAkq0E5mVjUIzqPP73PyyJe0cKHpR8UV3QZCpSQ2fO2qfNS3qgWwmWGT51Zv6flgl4A6+axAJyxdeKIonrH956Kt0XqB5nvSQ1mb0pkvlZQt/1O5BsGl4QflLGr4mk66hRlzCrRR5kAyKpP5owdNyclZq+HBvE9OAbj6CG+L+l9bK2AvLmzOvZua89Xv+V/QKzG17bwQ+wL3h4M5GGeigvKjcodCFVRqlOC0Lnfd6g85L/YdsPux1F9h6ul+LgQDf21CTKthV4UnkcGtNOw8QwVNyWDclA+magAmRvXP1XxoM0m3rQXCovaHUfxKP+UbmojYHDOu5ZlkDkZEHkDs8rAh2f+JTsR8Ik90iU/t4iBXk7YyymBQFQdjFyl0KJVY=

On Sun,  8 Nov 2026 21:16:19 +0530
pavankumaryalagada@gmail.com wrote:

> From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
> 
> Tracepoint definitions consume kernel memory even when they are not
> used. When tracepoints are only used in code compiled under a specific
> configuration, their definitions should also be guarded by the same
> configuration to avoid wasting memory.
> 

This is true. And soon I want to make building the kernel with "U=1" always
enabled (without the "U=1" of course) which will add warnings for any
unused tracepoint.


> The nfs_atomic_open_enter and nfs_atomic_open_exit tracepoints are
> only used in nfs_atomic_open(), which is compiled only when
> CONFIG_NFS_V4 is enabled. Guard their definitions with
> the same config to avoid unused tracepoints and reduce memory usage
> by approximately 8 KiB.
> 
> Fixes: 6e0d0be715fe ("NFS: Add event tracing for generic NFS lookups")
> Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
> ---
> v4:
> - Clarify the commit message as suggested by Steven.
> 
> v3:
> - Clarify why unused tracepoint definitions waste memory and include
>   the measured memory reduction.
> 
> v2:
> - Explain why the tracepoint definitions should be guarded.
> 
> v1: https://lore.kernel.org/outreachy/E78430D8-5F7C-47FD-ADE7-6AA995F88A53@inria.fr/T/#t
> ---
>  fs/nfs/nfstrace.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
> index b15c1732c869..1b17e8b02692 100644
> --- a/fs/nfs/nfstrace.h
> +++ b/fs/nfs/nfstrace.h
> @@ -514,6 +514,7 @@ DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup);
>  DEFINE_NFS_LOOKUP_EVENT(nfs_readdir_lookup_revalidate_failed);
>  DEFINE_NFS_LOOKUP_EVENT_DONE(nfs_readdir_lookup_revalidate);
>  
> +#if IS_ENABLED(CONFIG_NFS_V4)
>  TRACE_EVENT(nfs_atomic_open_enter,
>  		TP_PROTO(
>  			const struct inode *dir,
> @@ -590,6 +591,7 @@ TRACE_EVENT(nfs_atomic_open_exit,
>  			__get_str(name)
>  		)
>  );
> +#endif /* CONFIG_NFS_V4 */

This event is only used when CONFIG_NFS_V4 is enabled, so...

Reviewed-by: Steven Rostedt <rostedt@goomis.org>

-- Steve


>  
>  TRACE_EVENT(nfs_create_enter,
>  		TP_PROTO(

